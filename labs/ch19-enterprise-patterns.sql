-- Chapter 19: Enterprise Patterns and Case Studies
-- Runnable version of the chapter's listings, in book order. Run: python run_all.py 19

-- Setup (not in the book): the lumen database and a clean state, so the lab can be run again.
CREATE DATABASE IF NOT EXISTS lumen;
DROP VIEW IF EXISTS lumen.partner_hourly_mv;
DROP TABLE IF EXISTS lumen.partner_hourly;
DROP TABLE IF EXISTS lumen.partner_events;
-- @server
DROP QUOTA IF EXISTS per_tenant;
DROP ROW POLICY IF EXISTS tenant_only ON lumen.partner_events;
DROP ROW POLICY IF EXISTS others_all ON lumen.partner_events;
DROP USER IF EXISTS partner_api;
-- @end

-- >>> chapters/ch19-enterprise-patterns/lab-01.sql
CREATE TABLE lumen.partner_events
(
    tenant_id  UInt32,
    ts         DateTime,
    vehicle_id UInt32,
    event      LowCardinality(String),
    request_id UInt64
)
ENGINE = MergeTree
PARTITION BY toYYYYMM(ts)
ORDER BY (tenant_id, toStartOfHour(ts), cityHash64(request_id))
SAMPLE BY cityHash64(request_id);

-- >>> chapters/ch19-enterprise-patterns/lab-02.sql
INSERT INTO lumen.partner_events
SELECT if(number % 10 < 8, 1, 2 + number % 50),
       now() - toIntervalSecond(number % 2592000),
       number % 20000,
       ['unlock', 'lock', 'battery_low', 'move'][number % 4 + 1],
       number
FROM numbers(50000000);

-- >>> chapters/ch19-enterprise-patterns/lab-03.sql
SELECT event, count() FROM lumen.partner_events WHERE tenant_id = 17 GROUP BY event;
SELECT event, count() FROM lumen.partner_events WHERE tenant_id = 1 GROUP BY event;

-- @server  (system.query_log exists on a ClickHouse server; on chDB compare with EXPLAIN below)
SYSTEM FLUSH LOGS;
SELECT query, read_rows, query_duration_ms FROM system.query_log
WHERE type = 'QueryFinish' AND query LIKE '%partner_events WHERE tenant_id%'
ORDER BY event_time DESC LIMIT 2;

-- @end
EXPLAIN indexes = 1 SELECT event, count() FROM lumen.partner_events WHERE tenant_id = 17 GROUP BY event;

-- >>> chapters/ch19-enterprise-patterns/lab-04.sql
CREATE TABLE lumen.partner_hourly
(tenant_id UInt32, hour DateTime, event LowCardinality(String), events UInt64)
ENGINE = SummingMergeTree ORDER BY (tenant_id, hour, event);

CREATE MATERIALIZED VIEW lumen.partner_hourly_mv TO lumen.partner_hourly AS
SELECT tenant_id, toStartOfHour(ts) AS hour, event, count() AS events
FROM lumen.partner_events GROUP BY tenant_id, hour, event;

INSERT INTO lumen.partner_hourly
SELECT tenant_id, toStartOfHour(ts), event, count() FROM lumen.partner_events GROUP BY ALL;

-- The summary matches the raw table (1 = yes)
-- @expect 1
SELECT (SELECT sum(events) FROM lumen.partner_hourly WHERE tenant_id = 1)
     = (SELECT count() FROM lumen.partner_events WHERE tenant_id = 1);

-- >>> chapters/ch19-enterprise-patterns/lab-05.sql
SELECT event, count() * 10 AS approx FROM lumen.partner_events SAMPLE 0.1
WHERE tenant_id = 1 GROUP BY event;

-- @server  (users, row policies and quotas need a server)
-- >>> chapters/ch19-enterprise-patterns/lab-06.sql
CREATE USER partner_api IDENTIFIED WITH sha256_password BY 'Api-Lab-Passw0rd!';
GRANT SELECT ON lumen.partner_events TO partner_api;

CREATE ROW POLICY tenant_only ON lumen.partner_events FOR SELECT
    USING tenant_id = toUInt32(getSetting('SQL_tenant_id')) TO partner_api;
CREATE ROW POLICY others_all ON lumen.partner_events FOR SELECT
    USING 1 TO ALL EXCEPT partner_api;

-- >>> chapters/ch19-enterprise-patterns/lab-07.sql
CREATE QUOTA per_tenant KEYED BY client_key
    FOR INTERVAL 1 minute MAX queries = 20
    TO partner_api;
-- Check as the API user: clickhouse-client --user partner_api --password 'Api-Lab-Passw0rd!'
--   SELECT tenant_id, count() FROM lumen.partner_events GROUP BY tenant_id SETTINGS SQL_tenant_id = '17';
-- @end

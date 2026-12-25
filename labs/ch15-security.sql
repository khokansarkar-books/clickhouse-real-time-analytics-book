-- Chapter 15: Security and Governance
-- Runnable version of the chapter's lab. Run: python run_all.py 15
-- Users, roles, grants, row policies and quotas need a ClickHouse server, so on chDB only the
-- lab's tables and data are created. Against a server, run it as an administrator:
--   python run_all.py 15 --server http://localhost:8123 --user lumen --password lumen_dev_password
-- The section listings (15.2 to 15.6) are the same statements the lab uses, shown one by one in the
-- book; they are kept below the lab as a reference and not run twice.

-- Setup (not in the book): start from a clean state so the lab can be run again.
DROP TABLE IF EXISTS lumen.riders;
DROP TABLE IF EXISTS lumen.trips;
-- @server
DROP ROW POLICY IF EXISTS own_city ON lumen.trips;
DROP ROW POLICY IF EXISTS everyone_else ON lumen.trips;
DROP USER IF EXISTS maria, lea, tom;
DROP ROLE IF EXISTS analyst, city_ops;
-- @end

-- >>> chapters/ch15-security/lab-01.sql
CREATE DATABASE IF NOT EXISTS lumen;

CREATE TABLE lumen.riders
(rider_id UInt32, name String COMMENT 'PII', email String COMMENT 'PII',
 phone String COMMENT 'PII', home_city LowCardinality(String), plan LowCardinality(String))
ENGINE = MergeTree ORDER BY rider_id;

INSERT INTO lumen.riders
SELECT number, concat('Rider ', toString(number)), concat('rider', toString(number), '@example.com'),
       concat('+3361234', leftPad(toString(number % 10000), 4, '0')),
       ['Berlin', 'Paris', 'Austin', 'Lisbon'][number % 4 + 1], ['pay-as-you-go', 'monthly'][number % 2 + 1]
FROM numbers(100000);

CREATE TABLE lumen.trips
(trip_id UInt64, rider_id UInt32, city LowCardinality(String), start_time DateTime, fare Decimal(10, 2))
ENGINE = MergeTree ORDER BY (city, start_time);

INSERT INTO lumen.trips
SELECT number, number % 100000, ['Berlin', 'Paris', 'Austin', 'Lisbon'][number % 4 + 1],
       now() - toIntervalSecond(number % 2592000), round(1 + (number % 3000) / 100, 2)
FROM numbers(1000000);

-- @server  (access control needs a server)
-- >>> chapters/ch15-security/lab-02.sql
CREATE ROLE analyst;
GRANT SELECT ON lumen.trips TO analyst;
GRANT SELECT(rider_id, home_city, plan) ON lumen.riders TO analyst;

CREATE ROLE city_ops;
GRANT SELECT ON lumen.trips TO city_ops;

-- >>> chapters/ch15-security/lab-03.sql
CREATE ROW POLICY own_city ON lumen.trips FOR SELECT
    USING has(splitByChar(',', getSetting('SQL_cities')), city)
    TO city_ops;

CREATE ROW POLICY everyone_else ON lumen.trips FOR SELECT USING 1 TO ALL EXCEPT city_ops;

-- >>> chapters/ch15-security/lab-04.sql
CREATE USER maria IDENTIFIED WITH sha256_password BY 'Maria-Lab-Passw0rd!';
GRANT analyst TO maria;

CREATE USER lea IDENTIFIED WITH sha256_password BY 'Lea-Lab-Passw0rd!'
    SETTINGS SQL_cities = 'Paris' CONST;
GRANT city_ops TO lea;

CREATE USER tom IDENTIFIED WITH sha256_password BY 'Tom-Lab-Passw0rd!'
    SETTINGS SQL_cities = 'Berlin' CONST;
GRANT city_ops TO tom;

-- >>> chapters/ch15-security/lab-05.sql
-- Step 5 runs as maria: clickhouse-client --user maria --password 'Maria-Lab-Passw0rd!'
-- (and then as lea and tom, who see only their city). The runner connects as one user, so these
-- are skipped; run them yourself in clickhouse-client.
-- @skip
SELECT city, count() FROM lumen.trips GROUP BY city;      -- all four cities
-- @skip
SELECT home_city, count() FROM lumen.riders GROUP BY home_city;  -- works
-- @skip
SELECT email FROM lumen.riders LIMIT 1;                   -- fails: no access to email
-- @skip
SELECT * FROM lumen.riders LIMIT 1;                       -- also fails
-- @skip
SELECT * FROM system.quota_usage;                         -- your usage so far

-- >>> chapters/ch15-security/lab-06.sql
SYSTEM FLUSH LOGS;

SELECT event_time, user, type, exception_code, query
FROM system.query_log
WHERE query ILIKE '%lumen.riders%' AND event_date = today()
ORDER BY event_time;
-- @end

-- ---------------------------------------------------------------------------------------------
-- Section listings, for reference (not run: the lab above creates the same objects)
-- >>> chapters/ch15-security/15.2-authentication.sql
-- CREATE USER maria
--     IDENTIFIED WITH bcrypt_password BY 'a-long-unique-passphrase'
--     HOST IP '10.20.0.0/16';

-- GRANT analyst TO maria;   -- the analyst role is created in Section 15.3

-- >>> chapters/ch15-security/15.3-authorization-roles-and-grants-1.sql
-- CREATE ROLE analyst;
-- GRANT SELECT ON lumen.trips TO analyst;
-- GRANT SELECT ON lumen.mart_city_daily TO analyst;

-- GRANT analyst TO maria;

-- >>> chapters/ch15-security/15.3-authorization-roles-and-grants-2.sql
-- GRANT SELECT(rider_id, home_city, signup_date, plan) ON lumen.riders TO analyst;

-- >>> chapters/ch15-security/15.3-authorization-roles-and-grants-3.sql
-- CREATE SETTINGS PROFILE analyst_limits
--     SETTINGS max_execution_time = 120 MAX 600,
--              max_memory_usage = 20000000000 READONLY
--     TO analyst;

-- CREATE QUOTA analyst_quota
--     FOR INTERVAL 1 hour MAX queries = 2000, read_rows = 50000000000
--     TO analyst;

-- >>> chapters/ch15-security/15.4-row-policies-and-masking-1.sql
-- CREATE ROW POLICY paris_only ON lumen.trips
--     FOR SELECT USING city = 'Paris' TO city_ops_paris;

-- >>> chapters/ch15-security/15.4-row-policies-and-masking-2.sql
-- CREATE ROW POLICY everyone_else ON lumen.trips
--     FOR SELECT USING 1 TO ALL EXCEPT city_ops_paris;

-- >>> chapters/ch15-security/15.4-row-policies-and-masking-3.sql
-- CREATE ROW POLICY own_city ON lumen.trips FOR SELECT
--     USING has(splitByChar(',', getSetting('SQL_cities')), city) TO city_ops;

-- ALTER USER lea SETTINGS SQL_cities = 'Paris' CONST;

-- >>> chapters/ch15-security/15.4-row-policies-and-masking-4.sql
-- ClickHouse Cloud
-- CREATE MASKING POLICY mask_rider_contact ON lumen.riders
--     UPDATE email = concat('***@', domain(email)),
--            phone = concat('*******', right(phone, 4))
--     TO support_agent;

-- >>> chapters/ch15-security/15.6-auditing.sql
-- SELECT event_time, user, client_hostname, query_kind, query
-- FROM system.query_log
-- WHERE type = 'QueryFinish'
--   AND has(tables, 'lumen.riders')
--   AND event_date >= today() - 7
-- ORDER BY event_time DESC;


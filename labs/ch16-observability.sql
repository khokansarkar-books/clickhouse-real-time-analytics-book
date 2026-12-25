-- Chapter 16: Observability and Monitoring
-- Runnable version of the chapter's listings, in book order. Run: python run_all.py 16

-- Setup (not in the book): the lumen database.
CREATE DATABASE IF NOT EXISTS lumen;

-- >>> chapters/ch16-observability/16.2-the-key-signals-1.sql
-- @server  (system.query_log exists on a ClickHouse server, not in chDB)
SELECT normalized_query_hash,
       any(query)                                AS example,
       count()                                   AS runs,
       quantile(0.95)(query_duration_ms)         AS p95_ms,
       formatReadableSize(sum(read_bytes))       AS read
FROM system.query_log
WHERE type = 'QueryFinish' AND event_time > now() - INTERVAL 1 HOUR
GROUP BY normalized_query_hash
ORDER BY p95_ms DESC
LIMIT 10;

-- >>> chapters/ch16-observability/16.2-the-key-signals-2.sql
SELECT errorCodeToName(exception_code) AS error, count() AS n, any(query) AS example
FROM system.query_log
WHERE type IN ('ExceptionBeforeStart', 'ExceptionWhileProcessing')
  AND event_time > now() - INTERVAL 1 HOUR
GROUP BY error ORDER BY n DESC;

-- @end
-- >>> chapters/ch16-observability/16.2-the-key-signals-3.sql
SELECT database, table, partition, count() AS parts
FROM system.parts
WHERE active
GROUP BY database, table, partition
ORDER BY parts DESC
LIMIT 10;

-- >>> chapters/ch16-observability/16.2-the-key-signals-4.sql
SELECT query_id, user, elapsed, formatReadableSize(memory_usage) AS mem, query
FROM system.processes ORDER BY elapsed DESC;

-- @skip  Replace '...' with a query_id from the query above.
KILL QUERY WHERE query_id = '...';

-- chapters/ch16-observability/16.3-dashboards-metrics-export-and-alerts.xml is a xml listing: see that file.

-- >>> chapters/ch16-observability/16.6-searching-logs-with-full-text-1.sql
CREATE TABLE lumen.app_logs
(
    ts          DateTime64(3),
    service     LowCardinality(String),
    level       LowCardinality(String),
    message     String,
    INDEX message_idx message TYPE text(tokenizer = splitByNonAlpha)
)
ENGINE = MergeTree
PARTITION BY toDate(ts)
ORDER BY (service, ts);

-- Setup (not in the book): a few log lines to search
INSERT INTO lumen.app_logs
SELECT now64(3) - toIntervalSecond(number * 7), ['api', 'unlock-service', 'payments'][number % 3 + 1],
       ['INFO', 'WARN', 'ERROR'][number % 3 + 1],
       ['vehicle unlock ok', 'unlock request timeout after 5s', 'payment captured', 'scooter unlock timeout, retrying'][number % 4 + 1]
FROM numbers(10000);
-- >>> chapters/ch16-observability/16.6-searching-logs-with-full-text-2.sql
-- every log line from the last day that mentions both tokens
SELECT ts, service, message
FROM lumen.app_logs
WHERE hasAllTokens(message, ['unlock', 'timeout'])
  AND ts >= now() - INTERVAL 1 DAY
ORDER BY ts DESC
LIMIT 100;

-- >>> chapters/ch16-observability/16.6-searching-logs-with-full-text-3.sql
-- Section 16.6 shows how to add the index to an existing table; the table above already has it,
-- so it is dropped first (not in the book).
ALTER TABLE lumen.app_logs DROP INDEX message_idx;
ALTER TABLE lumen.app_logs ADD INDEX message_idx message TYPE text(tokenizer = splitByNonAlpha);
ALTER TABLE lumen.app_logs MATERIALIZE INDEX message_idx SETTINGS mutations_sync = 2;

-- >>> chapters/ch16-observability/16.7-joining-telemetry-with-business-data.sql
-- @server  (otel_traces comes from ClickStack, lab Step 3; lumen.trips from Chapter 3)
SELECT t.city,
       quantile(0.95)(s.Duration) / 1e6 AS p95_unlock_ms,
       count()                          AS unlocks,
       sum(t.fare)                      AS revenue
FROM otel_traces AS s
INNER JOIN lumen.trips AS t ON t.trip_id = toUInt64(s.SpanAttributes['trip_id'])
WHERE s.SpanName = 'unlock_vehicle'
  AND s.Timestamp >= yesterday() AND s.Timestamp < today()
GROUP BY t.city
ORDER BY p95_unlock_ms DESC;

-- @end
-- >>> chapters/ch16-observability/lab-01.sql
CREATE TABLE lumen.events_bad (ts DateTime, city String, v UInt32)
ENGINE = MergeTree PARTITION BY toStartOfHour(ts) ORDER BY ts;

-- run this about 200 times from a shell loop, with async inserts off
-- @repeat 200
INSERT INTO lumen.events_bad SETTINGS async_insert = 0
SELECT now() - toIntervalHour(rand() % 48), 'Paris', rand() FROM numbers(10);

-- Too many parts: one partition per hour and 200 tiny inserts (the 16.2 parts query shows it)
SELECT count() AS active_parts, uniqExact(partition) AS partitions
FROM system.parts WHERE database = 'lumen' AND table = 'events_bad' AND active;
-- >>> chapters/ch16-observability/lab-02.sql
-- @server
SELECT user, count() AS inserts, sum(written_rows) AS rows, avg(written_rows) AS rows_per_insert
FROM system.query_log
WHERE query_kind = 'Insert' AND type = 'QueryFinish' AND event_time > now() - INTERVAL 10 MINUTE
GROUP BY user;

-- chapters/ch16-observability/lab-03.sh is a bash listing: see that file.

-- Step 3 starts ClickStack: chapters/ch16-observability/lab-03.sh
-- >>> chapters/ch16-observability/lab-04.sql
SHOW CREATE TABLE otel_traces;

SELECT ServiceName, count() AS spans, quantile(0.95)(Duration) / 1e6 AS p95_ms
FROM otel_traces
GROUP BY ServiceName
ORDER BY p95_ms DESC;
-- @end

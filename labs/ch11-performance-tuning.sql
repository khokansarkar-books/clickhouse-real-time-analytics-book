-- Chapter 11: Performance Tuning and Query Optimization
-- Runnable version of the chapter's listings, in book order. Run: python run_all.py 11

-- Setup (not in the book): the denormalized trips sample data (Section 6.5), with a
-- payment_method column for the hypothetical index in Section 11.4.
-- @include common/trips_denormalized.sql
ALTER TABLE trips ADD COLUMN payment_method LowCardinality(String)
    DEFAULT ['card', 'wallet', 'upi', 'cash'][trip_id % 4 + 1];
ALTER TABLE trips MATERIALIZE COLUMN payment_method SETTINGS mutations_sync = 1;

-- >>> chapters/ch11-performance-tuning/11.2-finding-slow-queries-1.sql
-- @server  (system.query_log exists on a ClickHouse server, not in chDB)
SELECT
    normalized_query_hash,
    any(query)                              AS example,
    count()                                 AS runs,
    round(avg(query_duration_ms))           AS avg_ms,
    round(quantile(0.95)(query_duration_ms)) AS p95_ms,
    formatReadableSize(sum(read_bytes))     AS total_read,
    formatReadableSize(max(memory_usage))   AS max_memory
FROM system.query_log
WHERE type = 'QueryFinish'
  AND event_time >= now() - INTERVAL 1 DAY
  AND query_kind = 'Select'
GROUP BY normalized_query_hash
ORDER BY sum(query_duration_ms) DESC
LIMIT 20;

-- >>> chapters/ch11-performance-tuning/11.2-finding-slow-queries-2.sql
-- @server  (system.query_log exists on a ClickHouse server, not in chDB)
SELECT event_time, exception_code, exception, query
FROM system.query_log
WHERE type IN ('ExceptionBeforeStart', 'ExceptionWhileProcessing')
  AND event_time >= now() - INTERVAL 1 DAY
ORDER BY event_time DESC
LIMIT 20;

-- @end
-- >>> chapters/ch11-performance-tuning/11.3-reading-explain-and-profiling-1.sql
EXPLAIN indexes = 1
SELECT vehicle_model, count(), sum(fare)
FROM trips
WHERE city = 'Pune' AND start_time >= '2026-12-01' AND start_time < '2026-12-08'
GROUP BY vehicle_model;

-- >>> chapters/ch11-performance-tuning/11.3-reading-explain-and-profiling-2.sql
-- @server  (system.query_log exists on a ClickHouse server, not in chDB)
SELECT
    query_duration_ms,
    read_rows, formatReadableSize(read_bytes) AS read,
    formatReadableSize(memory_usage) AS memory,
    ProfileEvents['SelectedMarks']               AS marks,
    ProfileEvents['RealTimeMicroseconds'] / 1e6  AS real_s,
    ProfileEvents['UserTimeMicroseconds'] / 1e6  AS cpu_s,
    ProfileEvents['OSReadBytes']                 AS disk_read_bytes,
    ProfileEvents['ReadBufferFromS3Bytes']       AS s3_read_bytes
FROM system.query_log
WHERE query_id = '<the query id>' AND type = 'QueryFinish';

-- @end
-- >>> chapters/ch11-performance-tuning/11.4-data-skipping-indexes-1.sql
ALTER TABLE trips ADD INDEX idx_rider rider_id TYPE bloom_filter(0.01) GRANULARITY 4;
ALTER TABLE trips MATERIALIZE INDEX idx_rider;

-- >>> chapters/ch11-performance-tuning/11.4-data-skipping-indexes-2.sql
CREATE HYPOTHETICAL INDEX hyp_payment ON trips (payment_method)
TYPE set(10) GRANULARITY 1;

EXPLAIN WHATIF
SELECT count(), sum(fare)
FROM trips
WHERE payment_method = 'wallet' AND start_time >= today() - 30;

-- >>> chapters/ch11-performance-tuning/11.5-query-level-optimizations-1.sql
-- @skip  Fragments: WHERE clauses that can use the primary index.
WHERE city = 'Pune'
WHERE start_time >= '2026-12-01' AND start_time < '2026-12-08'
WHERE toDate(start_time) = '2026-12-07'        -- monotonic function of a key column

-- >>> chapters/ch11-performance-tuning/11.5-query-level-optimizations-2.sql
-- @skip  Fragments: WHERE clauses that cannot use the primary index.
WHERE lower(city) = 'pune'                     -- function the index cannot invert
WHERE city LIKE '%une'                         -- leading wildcard
WHERE start_time + INTERVAL 1 HOUR > now()     -- arithmetic on the column side

-- >>> chapters/ch11-performance-tuning/11.5-query-level-optimizations-3.sql
-- The 100 most recent Pune trips: reads only the last granules
SELECT trip_id, start_time, fare
FROM trips
WHERE city = 'Pune'
ORDER BY city, start_time DESC
LIMIT 100;

-- >>> chapters/ch11-performance-tuning/11.6-memory-optimization.sql
-- @server  (system.query_log exists on a ClickHouse server, not in chDB)
SELECT normalized_query_hash, any(query) AS example,
       formatReadableSize(max(memory_usage)) AS peak_memory, count() AS runs
FROM system.query_log
WHERE type = 'QueryFinish' AND event_time >= now() - INTERVAL 1 DAY
GROUP BY normalized_query_hash
ORDER BY max(memory_usage) DESC
LIMIT 10;

-- @end
-- >>> chapters/ch11-performance-tuning/11.8-concurrency-and-workloads.sql
CREATE RESOURCE cpu (MASTER THREAD, WORKER THREAD);

CREATE WORKLOAD all SETTINGS max_concurrent_threads = 32;
CREATE WORKLOAD dashboards IN all SETTINGS weight = 3;
CREATE WORKLOAD reports    IN all SETTINGS weight = 1;

-- @server  (needs the dashboard_app and report_jobs users on a server)
ALTER USER dashboard_app SETTINGS workload = 'dashboards';
ALTER USER report_jobs   SETTINGS workload = 'reports';

-- chapters/ch11-performance-tuning/11.9-benchmarking.sh is a bash listing: see that file.
-- @end

-- Hands-on lab: tune three slow queries (on 2 million rows here; the book uses 20 million)
-- Query A: a filter outside the key
SELECT count() FROM trips WHERE rider_id = 81734;
ALTER TABLE trips DROP INDEX idx_rider;
CREATE HYPOTHETICAL INDEX hyp_rider ON trips (rider_id) TYPE bloom_filter(0.01) GRANULARITY 4;
EXPLAIN WHATIF SELECT count() FROM trips WHERE rider_id = 81734;
ALTER TABLE trips ADD INDEX idx_rider rider_id TYPE bloom_filter(0.01) GRANULARITY 4;
ALTER TABLE trips MATERIALIZE INDEX idx_rider SETTINGS mutations_sync = 1;
EXPLAIN indexes = 1 SELECT count() FROM trips WHERE rider_id = 81734;
ALTER TABLE trips ADD PROJECTION by_rider (SELECT * ORDER BY rider_id, start_time);
ALTER TABLE trips MATERIALIZE PROJECTION by_rider SETTINGS mutations_sync = 1;
EXPLAIN indexes = 1 SELECT count() FROM trips WHERE rider_id = 81734;

-- Query B: a sort without the key, then with only the needed columns
SELECT * FROM trips ORDER BY fare DESC LIMIT 10;
SELECT trip_id, city, fare FROM trips ORDER BY fare DESC LIMIT 10;

-- Query C: a large GROUP BY, then with uniq and with spilling to disk
-- @expect-error MEMORY_LIMIT_EXCEEDED
SELECT rider_id, uniqExact(vehicle_id) FROM trips GROUP BY rider_id ORDER BY 2 DESC LIMIT 10
SETTINGS max_memory_usage = 20000000;
SELECT rider_id, uniq(vehicle_id) FROM trips GROUP BY rider_id ORDER BY 2 DESC LIMIT 10
SETTINGS max_memory_usage = 200000000;
SELECT rider_id, uniqExact(vehicle_id) FROM trips GROUP BY rider_id ORDER BY 2 DESC LIMIT 10
SETTINGS max_memory_usage = 200000000, max_bytes_ratio_before_external_group_by = 0.5;

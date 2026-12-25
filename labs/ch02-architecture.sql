-- Chapter 2: ClickHouse Architecture and Internal Design
-- Runnable version of the chapter's listings, in book order. Run: python run_all.py 2

-- >>> chapters/ch02-architecture/2.2-tables-parts-and-the-write-1.sql
CREATE TABLE trips
(
    trip_id     UInt64,
    city        LowCardinality(String),
    vehicle_id  String,
    start_time  DateTime,
    duration_s  UInt32,
    fare        Decimal(10, 2)
)
ENGINE = MergeTree
PARTITION BY toYYYYMM(start_time)
ORDER BY (city, start_time);

-- >>> chapters/ch02-architecture/2.2-tables-parts-and-the-write-2.sql
SELECT partition, name, rows, formatReadableSize(bytes_on_disk) AS size, level
FROM system.parts
WHERE table = 'trips' AND active
ORDER BY name;

-- >>> chapters/ch02-architecture/2.3-granules-marks-and-the-sparse-1.sql
SELECT count(), avg(duration_s)
FROM trips
WHERE city = 'Pune'
  AND start_time >= '2026-12-01' AND start_time < '2026-12-02';

-- >>> chapters/ch02-architecture/2.3-granules-marks-and-the-sparse-2.sql
EXPLAIN indexes = 1
SELECT count() FROM trips
WHERE city = 'Pune' AND start_time >= '2026-12-01' AND start_time < '2026-12-02';

-- >>> chapters/ch02-architecture/2.4-compression-and-codecs-1.sql
CREATE TABLE vehicle_telemetry
(
    vehicle_id  LowCardinality(String),
    ts          DateTime64(3) CODEC(DoubleDelta, ZSTD(1)),
    battery_pct UInt8         CODEC(T64, ZSTD(1)),
    speed_kmh   Float32       CODEC(Gorilla, ZSTD(1))
)
ENGINE = MergeTree
ORDER BY (vehicle_id, ts);

-- >>> chapters/ch02-architecture/2.4-compression-and-codecs-2.sql
SELECT name,
       formatReadableSize(data_compressed_bytes)   AS compressed,
       formatReadableSize(data_uncompressed_bytes) AS uncompressed,
       round(data_uncompressed_bytes / data_compressed_bytes, 1) AS ratio
FROM system.columns
WHERE table = 'trips'
ORDER BY data_compressed_bytes DESC;

-- >>> chapters/ch02-architecture/2.5-query-processing-1.sql
-- The syntax tree
EXPLAIN AST SELECT city, count() FROM trips GROUP BY city;

-- The logical plan, with index use
EXPLAIN PLAN indexes = 1
SELECT city, count() FROM trips WHERE city = 'Pune' GROUP BY city;

-- The physical pipeline, with the number of parallel streams
EXPLAIN PIPELINE
SELECT city, count() FROM trips GROUP BY city;

-- >>> chapters/ch02-architecture/2.5-query-processing-2.sql
-- @server  (system.query_log exists on a ClickHouse server, not in chDB)
SELECT query_duration_ms, read_rows, formatReadableSize(read_bytes) AS read,
       formatReadableSize(memory_usage) AS memory, query
FROM system.query_log
WHERE type = 'QueryFinish'
ORDER BY event_time DESC
LIMIT 10;
-- @end

-- >>> chapters/ch02-architecture/lab-01.sql
INSERT INTO trips
SELECT
    number AS trip_id,
    ['Pune','Berlin','Austin','Lisbon','Seoul'][number % 5 + 1] AS city,
    concat('SC-', toString(number % 50000)) AS vehicle_id,
    toDateTime('2026-10-01 00:00:00') + (number % (92 * 86400)) AS start_time,
    120 + (number * 7919) % 1800 AS duration_s,
    round(1 + ((number * 104729) % 2000) / 100, 2) AS fare
FROM numbers(20000000);

-- >>> chapters/ch02-architecture/lab-02.sql
OPTIMIZE TABLE trips FINAL;

-- >>> chapters/ch02-architecture/lab-03.sql
EXPLAIN indexes = 1
SELECT count() FROM trips
WHERE city = 'Pune' AND start_time >= '2026-12-01' AND start_time < '2026-12-02';

-- >>> chapters/ch02-architecture/lab-04.sql
EXPLAIN indexes = 1
SELECT count() FROM trips WHERE vehicle_id = 'SC-42';

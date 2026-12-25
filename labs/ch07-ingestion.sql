-- Chapter 7: Data Ingestion and Integration
-- Runnable version of the chapter's listings, in book order. Run: python run_all.py 7

-- Setup (not in the book): the vehicle_telemetry table from Section 5.2, a payments table,
-- the payments partner's files for 11 December 2026, the trips sample data and fx_rates.
-- @include common/trips.sql
CREATE TABLE vehicle_telemetry
(
    vehicle_id   LowCardinality(String),
    ts           DateTime64(3) CODEC(DoubleDelta, ZSTD(1)),
    lat          Float64,
    lon          Float64,
    battery_pct  UInt8,
    speed_kmh    Float32,
    INDEX idx_battery battery_pct TYPE minmax GRANULARITY 4
)
ENGINE = MergeTree
PARTITION BY toYYYYMM(ts)
PRIMARY KEY (vehicle_id, toStartOfHour(ts))
ORDER BY (vehicle_id, toStartOfHour(ts), ts)
TTL toDateTime(ts) + INTERVAL 90 DAY DELETE
SETTINGS index_granularity = 8192;
CREATE TABLE payments
(
    payment_id String, rider_id UInt32, amount Decimal(10, 2),
    currency LowCardinality(String), paid_at DateTime
)
ENGINE = MergeTree ORDER BY (paid_at, payment_id);
INSERT INTO FUNCTION file('payments_2026_12_11.csv', 'CSVWithNames')
SELECT concat('PAY-', toString(number)) AS payment_id, number % 2000000 AS rider_id,
       round(1 + (number * 7) % 2000 / 100, 2) AS amount, ['EUR','INR','USD','KRW'][number % 4 + 1] AS currency,
       toDateTime('2026-12-11 00:00:00') + number * 3 AS paid_at
FROM numbers(20000) SETTINGS engine_file_truncate_on_insert = 1;
INSERT INTO FUNCTION file('payments_2026_12_11.parquet', 'Parquet') SELECT * FROM file('payments_2026_12_11.csv')
SETTINGS engine_file_truncate_on_insert = 1;
CREATE TABLE fx_rates (currency String, rate_to_eur Float64, as_of DateTime) ENGINE = MergeTree ORDER BY currency;

-- chapters/ch07-ingestion/7.2-batch-inserts.py is a python listing: see that file.

-- >>> chapters/ch07-ingestion/7.3-asynchronous-inserts.sql
-- @server  (needs the telemetry_writer user on a server)
ALTER USER telemetry_writer SETTINGS async_insert = 1, wait_for_async_insert = 1;

-- @end
INSERT INTO vehicle_telemetry SETTINGS async_insert = 1, wait_for_async_insert = 1
VALUES ('SC-20931', now64(3), 18.5204, 73.8567, 71, 14.2);

-- >>> chapters/ch07-ingestion/7.4-file-formats-and-schema-inference-1.sql
DESCRIBE file('payments_2026_12_11.parquet');

SELECT * FROM file('payments_2026_12_11.csv') LIMIT 5;

-- >>> chapters/ch07-ingestion/7.4-file-formats-and-schema-inference-2.sql
INSERT INTO payments
SELECT payment_id, rider_id, toDecimal64(amount, 2), currency, paid_at
FROM file('payments_2026_12_11.csv');

-- >>> chapters/ch07-ingestion/7.5-object-storage-and-s3queue-1.sql
-- @server  (Sections 7.5 to 7.7 read a real bucket, a web API and a PostgreSQL server; replace
--          the addresses and credentials with your own)
INSERT INTO payments
SELECT *
FROM s3('https://lumen-partner-drop.s3.eu-west-1.amazonaws.com/payments/2026/12/*.parquet',
        '<access_key_id>', '<secret_access_key>');

-- >>> chapters/ch07-ingestion/7.5-object-storage-and-s3queue-2.sql
-- 1. A queue table that watches the bucket
CREATE TABLE payments_queue
(
    payment_id String, rider_id UInt32, amount Decimal(10, 2),
    currency LowCardinality(String), paid_at DateTime
)
ENGINE = S3Queue('https://lumen-partner-drop.s3.eu-west-1.amazonaws.com/payments/*/*/*.csv',
                 'CSVWithNames')
SETTINGS mode = 'unordered';

-- 2. A materialized view that moves each file's rows into the real table
CREATE MATERIALIZED VIEW payments_queue_mv TO payments AS
SELECT * FROM payments_queue;

-- chapters/ch07-ingestion/7.6-ingesting-over-http-1.sh is a bash listing: see that file.

-- chapters/ch07-ingestion/7.6-ingesting-over-http-2.sh is a bash listing: see that file.

-- >>> chapters/ch07-ingestion/7.6-ingesting-over-http-3.sql
INSERT INTO fx_rates
SELECT * FROM url('https://api.example.com/fx/latest.json', 'JSONEachRow');

-- >>> chapters/ch07-ingestion/7.7-reading-postgresql-and-mysql-directly.sql
SELECT plan, count()
FROM postgresql('pg.lumen.internal:5432', 'lumen_app', 'riders', 'readonly_user', '<password>')
GROUP BY plan;

-- @end
-- >>> chapters/ch07-ingestion/7.9-deduplication-and-safe-retries.sql
-- In the book the values are elided; here one trip is inserted twice with the same token.
-- Deduplication applies to replicated tables and to tables with non_replicated_deduplication_window set.
ALTER TABLE trips MODIFY SETTING non_replicated_deduplication_window = 100;
INSERT INTO trips SETTINGS insert_deduplication_token = 'batch-2026-12-11-000184'
VALUES (90000001, 'Pune', 'SC-20931', '2026-12-11 08:00:00', 620, 7.40);
INSERT INTO trips SETTINGS insert_deduplication_token = 'batch-2026-12-11-000184'
VALUES (90000001, 'Pune', 'SC-20931', '2026-12-11 08:00:00', 620, 7.40);
-- @expect 1
SELECT count() FROM trips WHERE trip_id = 90000001;

-- >>> chapters/ch07-ingestion/lab-01.sql
CREATE TABLE tel_single AS vehicle_telemetry;
CREATE TABLE tel_async  AS vehicle_telemetry;
CREATE TABLE tel_batch  AS vehicle_telemetry;

-- Steps 2 to 4 run from Python against a server: labs/ch07_compare_inserts.py.
-- Here, Step 4's single batch of 200,000 rows is generated in SQL so Step 5 has data.
INSERT INTO tel_batch
SELECT concat('SC-', toString(rand(1) % 5000 + 1)), toDateTime64('2026-12-11 08:00:00', 3) + number / 10,
       18.5 + randCanonical(2) / 10, 73.8 + randCanonical(3) / 10, rand(4) % 96 + 5, randCanonical(5) * 25
FROM numbers(200000);

-- chapters/ch07-ingestion/lab-02.py is a python listing: see that file.

-- >>> chapters/ch07-ingestion/lab-03.sql
SELECT count() FROM system.parts WHERE table = 'tel_batch' AND active;

-- >>> chapters/ch07-ingestion/lab-04.sql
INSERT INTO FUNCTION file('telemetry.parquet') SELECT * FROM tel_batch SETTINGS engine_file_truncate_on_insert = 1;
DESCRIBE file('telemetry.parquet');
-- Load it back with schema inference
CREATE TABLE tel_from_parquet ENGINE = MergeTree ORDER BY tuple() AS SELECT * FROM file('telemetry.parquet');
-- @expect 200000
SELECT count() FROM tel_from_parquet;

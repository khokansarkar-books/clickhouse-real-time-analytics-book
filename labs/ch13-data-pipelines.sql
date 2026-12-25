-- Chapter 13: Production Data Pipelines
-- Runnable version of the chapter's listings. Run: python run_all.py 13
-- The lab comes first here, because the Section 13.2 views read the tables the lab creates.
-- The dbt model (Section 13.3 and lab Step 8) is a dbt project in labs/ch13_dbt/.

-- >>> chapters/ch13-data-pipelines/lab-01.sql   (Step 1: the raw layer)
CREATE DATABASE IF NOT EXISTS lumen;

CREATE TABLE lumen.raw_trip_events
(
    trip_id UInt64, rider_id UInt32, city LowCardinality(String),
    event_type LowCardinality(String), event_time DateTime,
    fare Decimal(10, 2), inserted_at DateTime DEFAULT now()
)
ENGINE = MergeTree
PARTITION BY toYYYYMM(event_time)
ORDER BY (trip_id, event_time);

-- >>> chapters/ch13-data-pipelines/lab-02.sql   (Step 2: load events)
INSERT INTO lumen.raw_trip_events (trip_id, rider_id, city, event_type, event_time, fare)
SELECT intDiv(number, 2) AS t,
       (t * 7919) % 2000000,
       ['Berlin', 'Paris', 'Austin', 'Lisbon'][t % 4 + 1],
       if(number % 2 = 0, 'start', 'end'),
       toDateTime('2026-12-01 00:00:00') + (t * 37) % (11 * 86400) + if(number % 2 = 0, 0, 600),
       if(number % 2 = 0, 0, round(1 + (t % 3000) / 100, 2))
FROM numbers(2000000);

-- >>> chapters/ch13-data-pipelines/lab-03.sql   (Step 3: staging and serving tables)
CREATE TABLE lumen.stg_trips
(trip_id UInt64, rider_id UInt32, city LowCardinality(String),
 start_time DateTime, end_time DateTime, fare Decimal(10, 2))
ENGINE = MergeTree ORDER BY (city, start_time);

CREATE TABLE lumen.mart_city_daily
(city LowCardinality(String), day Date, trips UInt64, revenue Decimal(38, 2))
ENGINE = MergeTree ORDER BY (city, day);

-- Step 4: the Section 13.2 views, with REFRESH EVERY 1 MINUTE on the staging view as the lab says
-- >>> chapters/ch13-data-pipelines/13.2-transformation-options-in-clickhouse-1.sql
CREATE MATERIALIZED VIEW lumen.stg_trips_mv
REFRESH EVERY 1 MINUTE
TO lumen.stg_trips AS
SELECT trip_id,
       argMax(rider_id, event_time)   AS rider_id,
       argMax(city, event_time)       AS city,
       min(event_time)                AS start_time,
       max(event_time)                AS end_time,
       argMax(fare, event_time)       AS fare
FROM lumen.raw_trip_events
GROUP BY trip_id;

-- >>> chapters/ch13-data-pipelines/13.2-transformation-options-in-clickhouse-2.sql
CREATE MATERIALIZED VIEW lumen.mart_city_daily_mv
REFRESH DEPENDS ON lumen.stg_trips_mv
TO lumen.mart_city_daily AS
SELECT city, toDate(start_time) AS day, count() AS trips, sum(fare) AS revenue
FROM lumen.stg_trips
GROUP BY city, day;

-- Instead of waiting a minute, trigger the chain and wait for it
SYSTEM REFRESH VIEW lumen.stg_trips_mv;
SYSTEM WAIT VIEW lumen.stg_trips_mv;
SYSTEM WAIT VIEW lumen.mart_city_daily_mv;

-- >>> chapters/ch13-data-pipelines/lab-04.sql
SELECT view, status, last_success_time, next_refresh_time
FROM system.view_refreshes WHERE database = 'lumen';

SELECT * FROM lumen.mart_city_daily ORDER BY day, city LIMIT 8;
-- @expect 1000000
SELECT count() FROM lumen.stg_trips;

-- >>> chapters/ch13-data-pipelines/lab-05.sql   (Step 5: retries and late data)
INSERT INTO lumen.raw_trip_events (trip_id, rider_id, city, event_type, event_time, fare)
SELECT trip_id, rider_id, city, event_type, event_time, fare
FROM lumen.raw_trip_events WHERE trip_id < 1000;

INSERT INTO lumen.raw_trip_events (trip_id, rider_id, city, event_type, event_time, fare)
SELECT 5000000 + number, number, 'Paris', 'end', toDateTime('2026-12-03 18:00:00'), 12.50
FROM numbers(500);

SYSTEM REFRESH VIEW lumen.stg_trips_mv;
SYSTEM WAIT VIEW lumen.stg_trips_mv;
SYSTEM WAIT VIEW lumen.mart_city_daily_mv;
-- Retried events do not create duplicate trips; the 500 late trips are added
-- @expect 1000500
SELECT count() FROM lumen.stg_trips;

-- >>> chapters/ch13-data-pipelines/lab-06.sql   (Step 6: quality checks)
SELECT
    (SELECT count() FROM lumen.stg_trips WHERE fare < 0)               AS negative_fares,
    (SELECT count() FROM lumen.stg_trips WHERE end_time < start_time)  AS bad_durations,
    (SELECT uniqExact(trip_id) FROM lumen.raw_trip_events)
      - (SELECT count() FROM lumen.stg_trips)                          AS missing_trips,
    (SELECT dateDiff('minute', max(inserted_at), now())
       FROM lumen.raw_trip_events)                                     AS minutes_since_last_load;

-- >>> chapters/ch13-data-pipelines/lab-07.sql   (Step 7: an idempotent partition rebuild)
CREATE TABLE lumen.mart_city_daily_batch
(city LowCardinality(String), day Date, trips UInt64, revenue Decimal(38, 2))
ENGINE = MergeTree PARTITION BY day ORDER BY (city, day);

CREATE TABLE lumen.mart_build AS lumen.mart_city_daily_batch;

-- run this block twice (first run)
TRUNCATE TABLE lumen.mart_build;
INSERT INTO lumen.mart_build
SELECT city, toDate(start_time) AS day, count(), sum(fare)
FROM lumen.stg_trips WHERE toDate(start_time) = '2026-12-05'
GROUP BY city, day;
ALTER TABLE lumen.mart_city_daily_batch
REPLACE PARTITION ID '20261205' FROM lumen.mart_build;

SELECT sum(trips), sum(revenue) FROM lumen.mart_city_daily_batch;

-- (second run: the totals stay the same)
TRUNCATE TABLE lumen.mart_build;
INSERT INTO lumen.mart_build
SELECT city, toDate(start_time) AS day, count(), sum(fare)
FROM lumen.stg_trips WHERE toDate(start_time) = '2026-12-05'
GROUP BY city, day;
ALTER TABLE lumen.mart_city_daily_batch
REPLACE PARTITION ID '20261205' FROM lumen.mart_build;

-- @expect 1
SELECT (SELECT sum(trips) FROM lumen.mart_city_daily_batch)
     = (SELECT count() FROM lumen.stg_trips WHERE toDate(start_time) = '2026-12-05');

-- >>> chapters/ch13-data-pipelines/13.3-dbt-with-clickhouse-2.sql
-- @skip  A dbt model (Jinja and SQL): see labs/ch13_dbt/models/marts/mart_city_daily.sql
{{ config(materialized = 'incremental') }} SELECT 1;

-- >>> chapters/ch13-data-pipelines/13.5-idempotency-backfills-and-late-data-1.sql
-- @skip  Fragment: the rows after FORMAT JSONEachRow are elided.
INSERT INTO lumen.raw_trip_events
SETTINGS insert_deduplication_token = 'kafka-trips-p3-offset-918200'
FORMAT JSONEachRow ...;

-- >>> chapters/ch13-data-pipelines/13.5-idempotency-backfills-and-late-data-2.sql
-- Setup (not in the book): Section 13.5 replaces a monthly partition, so it assumes a mart partitioned
-- by month. The lab's mart_city_daily has no partition key, so it is recreated with one here.
DROP VIEW lumen.mart_city_daily_mv;
DROP TABLE lumen.mart_city_daily;
CREATE TABLE lumen.mart_city_daily
(city LowCardinality(String), day Date, trips UInt64, revenue Decimal(38, 2))
ENGINE = MergeTree PARTITION BY toYYYYMM(day) ORDER BY (city, day);

-- 1. Build the month into an empty table with the same structure
CREATE TABLE lumen.mart_city_daily_build AS lumen.mart_city_daily;

INSERT INTO lumen.mart_city_daily_build
SELECT city, toDate(start_time) AS day, count(), sum(fare)
FROM lumen.stg_trips
WHERE toYYYYMM(start_time) = 202612
GROUP BY city, day;

-- 2. Atomically replace that partition in the real table
ALTER TABLE lumen.mart_city_daily
REPLACE PARTITION 202612 FROM lumen.mart_city_daily_build;

-- >>> chapters/ch13-data-pipelines/13.7-data-quality-and-monitoring.sql
SELECT database, view, status, last_success_time, exception
FROM system.view_refreshes
WHERE exception != '' OR last_success_time < now() - INTERVAL 1 HOUR;

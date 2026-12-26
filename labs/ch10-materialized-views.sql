-- Chapter 10: Materialized Views, Projections and Dictionaries
-- Runnable version of the chapter's listings, in book order. Run: python run_all.py 10

-- Setup (not in the book): refreshable views need an Atomic database, so the lab works in one;
-- the denormalized trips sample data (Section 6.5); the target tables of Section 10.4, which the
-- book does not show; and the lumen.vehicles table the dictionary in Section 10.6 reads.
CREATE DATABASE IF NOT EXISTS lab ENGINE = Atomic;
USE lab;
-- @include common/trips_denormalized.sql
CREATE TABLE top_riders (rider_id UInt32, trips_30d UInt64, spend_30d Decimal(38, 2))
ENGINE = MergeTree ORDER BY rider_id;
CREATE TABLE rider_daily (day Date, rider_id UInt32, trips UInt64, spend Decimal(38, 2))
ENGINE = MergeTree ORDER BY (day, rider_id);
CREATE TABLE rider_segments (rider_id UInt32, segment LowCardinality(String))
ENGINE = MergeTree ORDER BY rider_id;
CREATE DATABASE IF NOT EXISTS lumen;
CREATE TABLE lumen.vehicles (vehicle_id String, model String, home_city String, battery_kwh Float32)
ENGINE = MergeTree ORDER BY vehicle_id;
INSERT INTO lumen.vehicles
SELECT concat('SC-', toString(number)), ['Swift S2','Swift S3','Cargo C1','Glide G1'][number % 4 + 1],
       ['Pune','Berlin','Austin','Lisbon','Seoul'][number % 5 + 1], [0.5, 0.6, 1.1, 0.7][number % 4 + 1]
FROM numbers(50000);

-- >>> chapters/ch10-materialized-views/10.2-incremental-materialized-views-1.sql
-- Target table
CREATE TABLE city_hourly_revenue
(
    city    LowCardinality(String),
    hour    DateTime,
    trips   UInt64,
    revenue Decimal(18, 2)
)
ENGINE = SummingMergeTree
ORDER BY (city, hour);

-- View
CREATE MATERIALIZED VIEW city_hourly_revenue_mv TO city_hourly_revenue AS
SELECT city, toStartOfHour(start_time) AS hour, count() AS trips, sum(fare) AS revenue
FROM trips
GROUP BY city, hour;

-- >>> chapters/ch10-materialized-views/10.2-incremental-materialized-views-2.sql
INSERT INTO city_hourly_revenue
SELECT city, toStartOfHour(start_time) AS hour, count(), sum(fare)
FROM trips
WHERE start_time < '2026-12-01'      -- everything before the view was created
GROUP BY city, hour;

-- >>> chapters/ch10-materialized-views/10.3-designing-pre-aggregated-tables-1.sql
CREATE TABLE trips_hourly_agg
(
    city           LowCardinality(String),
    vehicle_model  LowCardinality(String),
    hour           DateTime,
    trips          SimpleAggregateFunction(sum, UInt64),
    -- CORRECTION (in the book since 26 December 2026; see ERRATA.md): sum() of a Decimal returns Decimal(38, 2), so the column must use it.
    revenue        SimpleAggregateFunction(sum, Decimal(38, 2)),
    riders         AggregateFunction(uniq, UInt32),
    avg_duration   AggregateFunction(avg, UInt32),
    p95_duration   AggregateFunction(quantile(0.95), UInt32)
)
ENGINE = AggregatingMergeTree
PARTITION BY toYYYYMM(hour)
ORDER BY (city, hour, vehicle_model);

CREATE MATERIALIZED VIEW trips_hourly_agg_mv TO trips_hourly_agg AS
SELECT
    city, vehicle_model, toStartOfHour(start_time) AS hour,
    count()                         AS trips,
    sum(fare)                       AS revenue,
    uniqState(rider_id)             AS riders,
    avgState(duration_s)            AS avg_duration,
    quantileState(0.95)(duration_s) AS p95_duration
FROM trips
GROUP BY city, vehicle_model, hour;

-- >>> chapters/ch10-materialized-views/10.3-designing-pre-aggregated-tables-2.sql
SELECT
    vehicle_model,
    sum(trips)                               AS trips,
    sum(revenue)                             AS revenue,
    uniqMerge(riders)                        AS unique_riders,
    round(avgMerge(avg_duration) / 60, 1)    AS avg_minutes,
    round(quantileMerge(0.95)(p95_duration) / 60, 1) AS p95_minutes
FROM trips_hourly_agg
WHERE city = 'Pune' AND hour >= now() - INTERVAL 7 DAY
GROUP BY vehicle_model
ORDER BY trips DESC;

-- >>> chapters/ch10-materialized-views/10.3-designing-pre-aggregated-tables-3.sql
CREATE VIEW trips_hourly AS
SELECT city, vehicle_model, hour,
       sum(trips) AS trips, sum(revenue) AS revenue,
       uniqMerge(riders) AS unique_riders,
       avgMerge(avg_duration) AS avg_duration_s
FROM trips_hourly_agg
GROUP BY city, vehicle_model, hour;

-- >>> chapters/ch10-materialized-views/10.4-refreshable-materialized-views-1.sql
CREATE MATERIALIZED VIEW top_riders_mv
REFRESH EVERY 1 HOUR
TO top_riders AS
SELECT rider_id, count() AS trips_30d, sum(fare) AS spend_30d
FROM trips
WHERE start_time >= now() - INTERVAL 30 DAY
GROUP BY rider_id
ORDER BY spend_30d DESC
LIMIT 1000;

-- >>> chapters/ch10-materialized-views/10.4-refreshable-materialized-views-2.sql
CREATE MATERIALIZED VIEW rider_daily_mv
REFRESH EVERY 1 DAY OFFSET 1 HOUR
TO rider_daily AS
SELECT toDate(start_time) AS day, rider_id, count() AS trips, sum(fare) AS spend
FROM trips
WHERE start_time >= today() - 1 AND start_time < today()
GROUP BY day, rider_id;

CREATE MATERIALIZED VIEW rider_segments_mv
REFRESH DEPENDS ON rider_daily_mv
TO rider_segments AS
SELECT rider_id,
       multiIf(sum(trips) >= 20, 'power', sum(trips) >= 5, 'regular', 'occasional') AS segment
FROM rider_daily
WHERE day >= today() - 30
GROUP BY rider_id;

-- Wait for the chain to run once, so the views have data
SYSTEM WAIT VIEW rider_daily_mv;
SYSTEM WAIT VIEW rider_segments_mv;
-- >>> chapters/ch10-materialized-views/10.4-refreshable-materialized-views-3.sql
SYSTEM REFRESH VIEW top_riders_mv;
SYSTEM STOP VIEW top_riders_mv;
SYSTEM START VIEW top_riders_mv;

-- >>> chapters/ch10-materialized-views/10.5-projections-1.sql
ALTER TABLE trips ADD PROJECTION by_rider
(
    SELECT * ORDER BY rider_id, start_time
);

-- >>> chapters/ch10-materialized-views/10.5-projections-2.sql
ALTER TABLE trips ADD PROJECTION daily_city_totals
(
    SELECT city, toDate(start_time), count(), sum(fare), uniq(rider_id)
    GROUP BY city, toDate(start_time)
);

-- >>> chapters/ch10-materialized-views/10.5-projections-3.sql
ALTER TABLE trips MATERIALIZE PROJECTION daily_city_totals;

-- >>> chapters/ch10-materialized-views/10.5-projections-4.sql
EXPLAIN indexes = 1
SELECT city, count() FROM trips WHERE start_time >= today() - 30 GROUP BY city;

-- >>> chapters/ch10-materialized-views/10.6-dictionaries-1.sql
CREATE DICTIONARY vehicles_dict
(
    vehicle_id   String,
    model        String,
    home_city    String,
    battery_kwh  Float32
)
PRIMARY KEY vehicle_id
SOURCE(CLICKHOUSE(TABLE 'vehicles' DB 'lumen'))
LAYOUT(COMPLEX_KEY_HASHED())
LIFETIME(MIN 300 MAX 600);

-- >>> chapters/ch10-materialized-views/10.6-dictionaries-2.sql
SELECT
    dictGet('vehicles_dict', 'model', vehicle_id) AS model,
    count() AS trips,
    avg(duration_s) AS avg_s
FROM trips
WHERE start_time >= today() - 7
GROUP BY model;

-- >>> chapters/ch10-materialized-views/10.7-the-query-cache.sql
SELECT city, sum(trips) FROM trips_hourly_agg
WHERE hour >= now() - INTERVAL 1 DAY
GROUP BY city
SETTINGS use_query_cache = 1, query_cache_ttl = 30, query_cache_nondeterministic_function_handling = 'save';

-- Hands-on lab: speed up the operations dashboard
-- Step 1. The dashboard query against raw trips
SELECT vehicle_model, count() AS trips, sum(fare) AS revenue, uniq(rider_id) AS unique_riders,
       round(avg(duration_s) / 60, 1) AS avg_minutes, round(quantile(0.95)(duration_s) / 60, 1) AS p95_minutes
FROM trips
WHERE city = 'Pune' AND start_time >= toDateTime('2026-12-31 23:59:59') - INTERVAL 7 DAY
GROUP BY vehicle_model ORDER BY trips DESC;

-- Step 2. trips_hourly_agg and its view exist (Section 10.3); backfill with the view's query
INSERT INTO trips_hourly_agg
SELECT city, vehicle_model, toStartOfHour(start_time) AS hour, count(), sum(fare),
       uniqState(rider_id), avgState(duration_s), quantileState(0.95)(duration_s)
FROM trips GROUP BY city, vehicle_model, hour;

-- Step 3. The same question from the summary
SELECT vehicle_model, sum(trips) AS trips, sum(revenue) AS revenue, uniqMerge(riders) AS unique_riders,
       round(avgMerge(avg_duration) / 60, 1) AS avg_minutes,
       round(quantileMerge(0.95)(p95_duration) / 60, 1) AS p95_minutes
FROM trips_hourly_agg
WHERE city = 'Pune' AND hour >= toDateTime('2026-12-31 23:59:59') - INTERVAL 7 DAY
GROUP BY vehicle_model ORDER BY trips DESC;

-- Step 4. 10,000 new trips in the current hour appear in the summary at once
INSERT INTO trips
SELECT 60000000 + number, number, 'monthly', 'Pune', concat('SC-', toString(number % 50000)),
       'Swift S2', now(), 600, 4.50
FROM numbers(10000);
SELECT sum(trips) FROM trips_hourly_agg WHERE city = 'Pune' AND hour = toStartOfHour(now());
-- The summary agrees with the raw table for this hour (1 = yes)
-- @expect 1
SELECT (SELECT sum(trips) FROM trips_hourly_agg WHERE city = 'Pune' AND hour = toStartOfHour(now()))
     = (SELECT count() FROM trips WHERE city = 'Pune' AND toStartOfHour(start_time) = toStartOfHour(now()));

-- Step 5. The daily_city_totals projection (added and materialized above) answers a 30-day query
EXPLAIN SELECT city, toDate(start_time), count() FROM trips
WHERE start_time >= toDateTime('2026-12-31') - INTERVAL 30 DAY GROUP BY city, toDate(start_time);

-- Step 6. dictGet instead of a join: trips per vehicle home city
SELECT dictGet('vehicles_dict', 'home_city', vehicle_id) AS home_city, count() FROM trips GROUP BY home_city;
SELECT v.home_city, count() FROM trips AS t INNER JOIN lumen.vehicles AS v ON t.vehicle_id = v.vehicle_id GROUP BY v.home_city;

-- Step 7. Chain two refreshable views and check the order in system.view_refreshes
SYSTEM REFRESH VIEW rider_daily_mv;
SYSTEM WAIT VIEW rider_daily_mv;
SYSTEM WAIT VIEW rider_segments_mv;
SELECT view, status, last_success_time FROM system.view_refreshes ORDER BY last_success_time;

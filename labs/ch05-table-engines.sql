-- Chapter 5: Table Engines and the MergeTree Family
-- Runnable version of the chapter's listings, in book order. Run: python run_all.py 5

-- Setup (not in the book): the trips sample data with the rider_id column added in Section 4.5,
-- and trips_new_batch, the "new batch" Section 5.4 inserts from (here: the last day of trips).
-- @include common/trips.sql
ALTER TABLE trips ADD COLUMN rider_id UInt32 DEFAULT trip_id % 2000000;
CREATE VIEW trips_new_batch AS SELECT * FROM trips WHERE start_time >= '2026-12-31';

-- >>> chapters/ch05-table-engines/5.2-mergetree-in-depth-1.sql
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

-- >>> chapters/ch05-table-engines/5.2-mergetree-in-depth-2.sql
-- @skip  Fragment: TTL clauses that go inside a CREATE TABLE, shown one by one in the book.
-- Delete rows after 90 days
TTL toDateTime(ts) + INTERVAL 90 DAY DELETE

-- Move data older than 30 days to a cheaper disk
TTL toDateTime(ts) + INTERVAL 30 DAY TO VOLUME 'cold'

-- Recompress older data with a stronger codec
TTL toDateTime(ts) + INTERVAL 7 DAY RECOMPRESS CODEC(ZSTD(9))

-- Clear one column after a period, keep the row
lat Float64 TTL toDateTime(ts) + INTERVAL 30 DAY

-- >>> chapters/ch05-table-engines/5.2-mergetree-in-depth-3.sql
-- Merges running right now
SELECT table, elapsed, progress, num_parts, result_part_name
FROM system.merges;

-- Number of active parts per partition
SELECT partition, count() AS parts
FROM system.parts
WHERE table = 'vehicle_telemetry' AND active
GROUP BY partition
ORDER BY partition;

-- >>> chapters/ch05-table-engines/5.3-replacingmergetree-1.sql
CREATE TABLE vehicles
(
    vehicle_id   String,
    model        LowCardinality(String),
    city         LowCardinality(String),
    status       LowCardinality(String),
    battery_pct  UInt8,
    updated_at   DateTime64(3),
    is_deleted   UInt8 DEFAULT 0
)
ENGINE = ReplacingMergeTree(updated_at, is_deleted)
ORDER BY vehicle_id;

-- >>> chapters/ch05-table-engines/5.3-replacingmergetree-2.sql
INSERT INTO vehicles VALUES ('SC-20931', 'Swift S2', 'Pune', 'available', 92, '2026-12-11 08:00:00', 0);
INSERT INTO vehicles VALUES ('SC-20931', 'Swift S2', 'Pune', 'in_use',    90, '2026-12-11 08:05:00', 0);
INSERT INTO vehicles VALUES ('SC-20931', 'Swift S2', 'Pune', 'available', 71, '2026-12-11 08:31:00', 0);

-- >>> chapters/ch05-table-engines/5.3-replacingmergetree-3.sql
SELECT vehicle_id, status, battery_pct
FROM vehicles FINAL
WHERE city = 'Pune';

-- >>> chapters/ch05-table-engines/5.3-replacingmergetree-4.sql
SELECT vehicle_id,
       argMax(status, updated_at)      AS status,
       argMax(battery_pct, updated_at) AS battery_pct
FROM vehicles
WHERE city = 'Pune'
GROUP BY vehicle_id
HAVING argMax(is_deleted, updated_at) = 0;

-- >>> chapters/ch05-table-engines/5.3-replacingmergetree-5.sql
SELECT * FROM vehicles
ORDER BY updated_at DESC
LIMIT 1 BY vehicle_id;

-- >>> chapters/ch05-table-engines/5.4-summingmergetree-1.sql
CREATE TABLE city_hourly_revenue
(
    city      LowCardinality(String),
    hour      DateTime,
    trips     UInt64,
    revenue   Decimal(18, 2),
    minutes   UInt64
)
ENGINE = SummingMergeTree((trips, revenue, minutes))
ORDER BY (city, hour);

-- >>> chapters/ch05-table-engines/5.4-summingmergetree-2.sql
INSERT INTO city_hourly_revenue
SELECT city, toStartOfHour(start_time), count(), sum(fare), sum(duration_s) / 60
FROM trips_new_batch
GROUP BY city, toStartOfHour(start_time);

-- >>> chapters/ch05-table-engines/5.4-summingmergetree-3.sql
SELECT city, hour, sum(trips) AS trips, sum(revenue) AS revenue
FROM city_hourly_revenue
WHERE hour >= today() - 7
GROUP BY city, hour
ORDER BY city, hour;

-- >>> chapters/ch05-table-engines/5.5-aggregatingmergetree-1.sql
CREATE TABLE city_daily_stats
(
    city          LowCardinality(String),
    day           Date,
    riders        AggregateFunction(uniq, UInt32),
    avg_duration  AggregateFunction(avg, UInt32),
    p95_fare      AggregateFunction(quantile(0.95), Decimal(10, 2)),
    trips         SimpleAggregateFunction(sum, UInt64)
)
ENGINE = AggregatingMergeTree
ORDER BY (city, day);

-- >>> chapters/ch05-table-engines/5.5-aggregatingmergetree-2.sql
INSERT INTO city_daily_stats
SELECT city, toDate(start_time) AS day,
       uniqState(rider_id),
       avgState(duration_s),
       quantileState(0.95)(fare),
       count()
FROM trips
GROUP BY city, day;

-- >>> chapters/ch05-table-engines/5.5-aggregatingmergetree-3.sql
-- Daily
SELECT city, day, uniqMerge(riders) AS riders,
       round(avgMerge(avg_duration) / 60, 1) AS avg_minutes,
       quantileMerge(0.95)(p95_fare) AS p95_fare,
       sum(trips) AS trips
FROM city_daily_stats
GROUP BY city, day;

-- Weekly: states merge correctly across days
SELECT city, toStartOfWeek(day) AS week, uniqMerge(riders) AS weekly_riders
FROM city_daily_stats
GROUP BY city, week;

-- >>> chapters/ch05-table-engines/5.6-collapsingmergetree-and-versionedcollapsingmergetree-1.sql
CREATE TABLE ride_progress
(
    trip_id     UInt64,
    city        LowCardinality(String),
    distance_m  UInt32,
    fare        Decimal(10, 2),
    sign        Int8
)
ENGINE = CollapsingMergeTree(sign)
ORDER BY trip_id;

-- >>> chapters/ch05-table-engines/5.6-collapsingmergetree-and-versionedcollapsingmergetree-2.sql
INSERT INTO ride_progress VALUES (5001, 'Pune', 0, 0.00, 1);

-- >>> chapters/ch05-table-engines/5.6-collapsingmergetree-and-versionedcollapsingmergetree-3.sql
INSERT INTO ride_progress VALUES
    (5001, 'Pune', 0,    0.00, -1),
    (5001, 'Pune', 1450, 1.80,  1);

-- >>> chapters/ch05-table-engines/5.6-collapsingmergetree-and-versionedcollapsingmergetree-4.sql
SELECT city,
       sum(distance_m * sign) AS total_distance_m,
       sum(fare * sign)       AS total_fare,
       sum(sign)              AS rides_in_progress
FROM ride_progress
GROUP BY city
HAVING sum(sign) > 0;

-- >>> chapters/ch05-table-engines/5.6-collapsingmergetree-and-versionedcollapsingmergetree-5.sql
-- @skip  Fragment: only the ENGINE clause of a table.
ENGINE = VersionedCollapsingMergeTree(sign, version)

-- >>> chapters/ch05-table-engines/5.7-replicated-and-shared-variants.sql
-- @skip  Fragment (the column list is elided) and needs a cluster: Chapter 12's lab builds one.
CREATE TABLE trips ON CLUSTER lumen_cluster
( ... )
ENGINE = ReplicatedMergeTree('/clickhouse/tables/{shard}/lumen/trips', '{replica}')
ORDER BY (city, start_time);

-- >>> chapters/ch05-table-engines/lab-01.sql
-- @expect 3
SELECT count() FROM vehicles;          -- 3 rows before merging
-- @expect 1
SELECT count() FROM vehicles FINAL;    -- 1 row with FINAL
OPTIMIZE TABLE vehicles FINAL;
-- @expect 1
SELECT count() FROM vehicles;          -- 1 row after the merge

-- >>> chapters/ch05-table-engines/lab-02.sql
INSERT INTO city_hourly_revenue
SELECT city, toStartOfHour(start_time), count(), sum(fare), sum(duration_s) / 60
FROM trips WHERE trip_id % 2 = 0
GROUP BY city, toStartOfHour(start_time);

INSERT INTO city_hourly_revenue
SELECT city, toStartOfHour(start_time), count(), sum(fare), sum(duration_s) / 60
FROM trips WHERE trip_id % 2 = 1
GROUP BY city, toStartOfHour(start_time);

-- >>> chapters/ch05-table-engines/lab-03.sql
SELECT city, toStartOfWeek(start_time) AS week, uniq(rider_id)
FROM trips
GROUP BY city, week
ORDER BY city, week;

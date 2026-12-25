-- Chapter 6: Data Modeling and Schema Design
-- Runnable version of the chapter's listings, in book order. Run: python run_all.py 6

-- Setup (not in the book): the trips sample data with rider_id (Section 4.5), and small
-- riders, rider-history and telemetry tables for the examples in Sections 6.5 to 6.7.
-- @include common/trips.sql
ALTER TABLE trips ADD COLUMN rider_id UInt32 DEFAULT trip_id % 2000000;
CREATE TABLE riders (rider_id UInt32, plan LowCardinality(String)) ENGINE = MergeTree ORDER BY rider_id;
INSERT INTO riders SELECT number, ['pay_as_you_go','monthly','annual'][number % 3 + 1] FROM numbers(2000000);
CREATE DICTIONARY riders_dict (rider_id UInt64, plan String DEFAULT '')
PRIMARY KEY rider_id SOURCE(CLICKHOUSE(TABLE 'riders')) LAYOUT(HASHED()) LIFETIME(3600);
CREATE TABLE dim_rider_history (rider_id UInt32, plan LowCardinality(String), valid_from DateTime)
ENGINE = MergeTree ORDER BY (rider_id, valid_from);
INSERT INTO dim_rider_history SELECT number, 'pay_as_you_go', '2026-01-01' FROM numbers(2000000);
INSERT INTO dim_rider_history SELECT number, 'monthly', '2026-11-15' FROM numbers(2000000) WHERE number % 4 = 0;
CREATE VIEW fact_trips AS SELECT trip_id, rider_id, start_time FROM trips;
CREATE TABLE vehicle_telemetry (vehicle_id String, ts DateTime64(3), battery_pct UInt8)
ENGINE = MergeTree ORDER BY (vehicle_id, ts);

-- >>> chapters/ch06-data-modeling/6.2-choosing-the-ordering-key.sql
-- @skip  Fragment: the ORDER BY clause of the denormalized trips table (Section 6.5 has the full table).
ORDER BY (city, toStartOfDay(start_time), vehicle_model, start_time)

-- >>> chapters/ch06-data-modeling/6.3-primary-key-ordering-key-1.sql
-- @skip  Fragment: key clauses of a CREATE TABLE.
ORDER BY (city, toStartOfDay(start_time), vehicle_model, start_time)
PRIMARY KEY (city, toStartOfDay(start_time))

-- >>> chapters/ch06-data-modeling/6.3-primary-key-ordering-key-2.sql
ALTER TABLE trips ADD PROJECTION by_rider
(
    SELECT * ORDER BY rider_id, start_time
);
ALTER TABLE trips MATERIALIZE PROJECTION by_rider;

-- >>> chapters/ch06-data-modeling/6.5-denormalization-joins-and-dictionaries-1.sql
-- Setup (not in the book): replace the Chapter 2 trips table with the denormalized design.
DROP TABLE trips;
CREATE TABLE trips
(
    trip_id        UInt64,
    rider_id       UInt32,
    rider_plan     LowCardinality(String),   -- copied from riders
    city           LowCardinality(String),
    vehicle_id     String,
    vehicle_model  LowCardinality(String),   -- copied from vehicles
    start_time     DateTime,
    duration_s     UInt32,
    fare           Decimal(10, 2)
)
ENGINE = MergeTree
ORDER BY (city, toStartOfDay(start_time), vehicle_model, start_time);

-- Setup (not in the book): fill the denormalized table with the Chapter 2 generator, plus the
-- copied rider plan and vehicle model. The lab uses 20 million rows; 2 million here.
INSERT INTO trips
SELECT
    number AS trip_id,
    number % 2000000 AS rider_id,
    ['pay_as_you_go','monthly','annual'][number % 2000000 % 3 + 1] AS rider_plan,
    ['Pune','Berlin','Austin','Lisbon','Seoul'][number % 5 + 1] AS city,
    concat('SC-', toString(number % 50000)) AS vehicle_id,
    ['Swift S2','Swift S3','Cargo C1','Glide G1'][number % 50000 % 4 + 1] AS vehicle_model,
    toDateTime('2026-10-01 00:00:00') + ((number * 3967) % (92 * 86400)) AS start_time,
    120 + (number * 7919) % 1800 AS duration_s,
    round(1 + ((number * 104729) % 2000) / 100, 2) AS fare
FROM numbers(2000000);

-- >>> chapters/ch06-data-modeling/6.5-denormalization-joins-and-dictionaries-2.sql
SELECT dictGet('riders_dict', 'plan', rider_id) AS plan, count(), sum(fare)
FROM trips
GROUP BY plan;

-- >>> chapters/ch06-data-modeling/6.6-dimensional-modeling-in-clickhouse.sql
SELECT t.trip_id, h.plan
FROM fact_trips AS t
ASOF LEFT JOIN dim_rider_history AS h
    ON t.rider_id = h.rider_id AND t.start_time >= h.valid_from;

-- >>> chapters/ch06-data-modeling/6.7-ttl-and-the-data-lifecycle.sql
-- @server  (needs a storage policy with a 'warm' volume in the server configuration)
ALTER TABLE vehicle_telemetry MODIFY TTL
    toDateTime(ts) + INTERVAL 7 DAY  TO VOLUME 'warm',
    toDateTime(ts) + INTERVAL 90 DAY DELETE;

-- @end
-- >>> chapters/ch06-data-modeling/6.8-schema-evolution.sql
-- Setup (not in the book): steps 1 to 3 of Section 6.8 in their simplest form.
CREATE TABLE trips_v2 AS trips ENGINE = MergeTree PARTITION BY toYYYYMM(start_time)
    ORDER BY (city, toStartOfDay(start_time), vehicle_model, start_time);
INSERT INTO trips_v2 SELECT * FROM trips;
EXCHANGE TABLES trips AND trips_v2;

-- >>> chapters/ch06-data-modeling/lab-01.sql
-- The lab starts from the denormalized trips table; put the original back after the swap above.
EXCHANGE TABLES trips AND trips_v2;
CREATE TABLE trips_by_id    AS trips ENGINE = MergeTree ORDER BY trip_id;
CREATE TABLE trips_by_time  AS trips ENGINE = MergeTree ORDER BY start_time;
CREATE TABLE trips_by_city  AS trips ENGINE = MergeTree
    ORDER BY (city, toStartOfDay(start_time), vehicle_model, start_time);

-- >>> chapters/ch06-data-modeling/lab-02.sql
INSERT INTO trips_by_id   SELECT * FROM trips;
INSERT INTO trips_by_time SELECT * FROM trips;
INSERT INTO trips_by_city SELECT * FROM trips;
OPTIMIZE TABLE trips_by_id FINAL;
OPTIMIZE TABLE trips_by_time FINAL;
OPTIMIZE TABLE trips_by_city FINAL;

-- >>> chapters/ch06-data-modeling/lab-03.sql
SELECT table, formatReadableSize(sum(bytes_on_disk)) AS size
FROM system.parts
WHERE active AND table LIKE 'trips_by_%'
GROUP BY table;

-- >>> chapters/ch06-data-modeling/lab-04.sql
SELECT vehicle_model, count(), sum(fare)
FROM trips_by_city
WHERE city = 'Pune' AND start_time >= '2026-12-01' AND start_time < '2026-12-08'
GROUP BY vehicle_model;

-- Step 4 runs the same query against each table:
SELECT vehicle_model, count(), sum(fare) FROM trips_by_id
WHERE city = 'Pune' AND start_time >= '2026-12-01' AND start_time < '2026-12-08' GROUP BY vehicle_model;
SELECT vehicle_model, count(), sum(fare) FROM trips_by_time
WHERE city = 'Pune' AND start_time >= '2026-12-01' AND start_time < '2026-12-08' GROUP BY vehicle_model;

-- Step 5: a projection for rider lookups (Section 6.3)
EXPLAIN indexes = 1 SELECT count() FROM trips_by_city WHERE rider_id = 81734;
ALTER TABLE trips_by_city ADD PROJECTION by_rider (SELECT * ORDER BY rider_id, start_time);
ALTER TABLE trips_by_city MATERIALIZE PROJECTION by_rider SETTINGS mutations_sync = 1;
EXPLAIN indexes = 1 SELECT count() FROM trips_by_city WHERE rider_id = 81734;
SELECT count() FROM trips_by_city WHERE rider_id = 81734;

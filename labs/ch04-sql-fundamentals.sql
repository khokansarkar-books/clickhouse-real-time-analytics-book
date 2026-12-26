-- Chapter 4: ClickHouse SQL Fundamentals
-- Runnable version of the chapter's listings, in book order. Run: python run_all.py 4

-- Setup (not in the book): the trips sample data, plus the small tables this chapter's examples
-- assume already exist (vehicle telemetry, a city dictionary, trips with tags, trip paths).
-- @include common/trips.sql
CREATE TABLE vehicle_telemetry (vehicle_id String, ts DateTime, battery_pct UInt8)
ENGINE = MergeTree ORDER BY (vehicle_id, ts);
INSERT INTO vehicle_telemetry
SELECT concat('SC-', toString(number % 50000)), toDateTime('2026-09-30 00:00:00') + intDiv(number, 50000) * 21600,
       100 - intDiv(number, 50000) % 100
FROM numbers(50000 * 4 * 93);
CREATE TABLE city_countries (city String, country String) ENGINE = MergeTree ORDER BY city;
INSERT INTO city_countries VALUES ('Pune','India'), ('Berlin','Germany'), ('Austin','United States'), ('Lisbon','Portugal'), ('Seoul','South Korea');
CREATE DICTIONARY city_dict (city String, country String)
PRIMARY KEY city SOURCE(CLICKHOUSE(TABLE 'city_countries')) LAYOUT(COMPLEX_KEY_HASHED()) LIFETIME(3600);
CREATE TABLE trips_with_tags ENGINE = MergeTree ORDER BY trip_id AS
SELECT trip_id, arrayFilter(x -> x != '', [if(duration_s > 1800, 'long', ''), if(toDayOfWeek(start_time) >= 6, 'weekend', ''), if(fare > 15, 'premium', '')]) AS tags
FROM trips LIMIT 100000;
CREATE TABLE trip_paths ENGINE = MergeTree ORDER BY trip_id AS
SELECT trip_id, arrayMap(i -> concat('Z', toString((trip_id + i * 7) % 40)), range(2 + trip_id % 4)) AS zones
FROM trips LIMIT 100000;
-- The Parquet file read in Section 4.3, written from the sample data
INSERT INTO FUNCTION file('trips_2026_12.parquet', 'Parquet') SELECT * FROM trips WHERE start_time >= '2026-12-31' LIMIT 1000
SETTINGS engine_file_truncate_on_insert = 1;

-- >>> chapters/ch04-sql-fundamentals/4.2-ddl-databases-tables-and-views-1.sql
CREATE DATABASE IF NOT EXISTS lumen;
SHOW DATABASES;
DROP DATABASE IF EXISTS scratch;

-- >>> chapters/ch04-sql-fundamentals/4.2-ddl-databases-tables-and-views-2.sql
CREATE TABLE riders
(
    rider_id     UInt32,
    name         String,
    email        String,
    home_city    LowCardinality(String),
    plan         Enum8('pay_as_you_go' = 1, 'monthly' = 2, 'annual' = 3),
    signup_date  Date,
    is_active    Bool DEFAULT true,
    updated_at   DateTime DEFAULT now() COMMENT 'Last change from the source system'
)
ENGINE = ReplacingMergeTree(updated_at)
ORDER BY rider_id;

-- >>> chapters/ch04-sql-fundamentals/4.2-ddl-databases-tables-and-views-3.sql
SHOW TABLES;
DESCRIBE TABLE trips;
SHOW CREATE TABLE trips;

-- >>> chapters/ch04-sql-fundamentals/4.2-ddl-databases-tables-and-views-4.sql
CREATE TABLE trips_backup AS trips;

CREATE TABLE pune_trips
ENGINE = MergeTree ORDER BY start_time
AS SELECT * FROM trips WHERE city = 'Pune';

-- >>> chapters/ch04-sql-fundamentals/4.2-ddl-databases-tables-and-views-5.sql
ALTER TABLE trips ADD COLUMN payment_method LowCardinality(String) DEFAULT 'card';
ALTER TABLE trips MODIFY COLUMN fare Decimal(12, 2);
ALTER TABLE trips RENAME COLUMN payment_method TO pay_method;
ALTER TABLE trips DROP COLUMN pay_method;
ALTER TABLE trips MODIFY TTL start_time + INTERVAL 3 YEAR;

-- >>> chapters/ch04-sql-fundamentals/4.2-ddl-databases-tables-and-views-6.sql
ALTER TABLE trips DROP PARTITION 202610;
ALTER TABLE trips DETACH PARTITION 202611;
ALTER TABLE trips ATTACH PARTITION 202611;

-- >>> chapters/ch04-sql-fundamentals/4.2-ddl-databases-tables-and-views-7.sql
CREATE VIEW daily_city_trips AS
SELECT toDate(start_time) AS day, city, count() AS trips
FROM trips
GROUP BY day, city;

-- >>> chapters/ch04-sql-fundamentals/4.2-ddl-databases-tables-and-views-8.sql
CREATE VIEW city_trips AS
SELECT * FROM trips WHERE city = {city:String};

SELECT count() FROM city_trips(city = 'Pune');

-- >>> chapters/ch04-sql-fundamentals/4.2-ddl-databases-tables-and-views-9.sql
TRUNCATE TABLE trips_backup;   -- remove all rows, keep the table
DROP TABLE trips_backup;       -- remove the table

-- >>> chapters/ch04-sql-fundamentals/4.3-dml-inserting-updating-and-deleting-1.sql
-- Explicit values
INSERT INTO riders (rider_id, name, email, home_city, plan, signup_date)
VALUES (1, 'Asha Rao', 'asha@example.com', 'Pune', 'monthly', '2026-03-14'),
       (2, 'Jonas Weber', 'jonas@example.com', 'Berlin', 'annual', '2026-05-02');

-- From another query
INSERT INTO pune_trips SELECT * FROM trips WHERE city = 'Pune';

-- From a file or object storage, reading the format automatically
INSERT INTO trips SELECT * FROM file('trips_2026_12.parquet');
-- @server  (needs your own S3 bucket in place of 'bucket')
INSERT INTO trips SELECT * FROM s3('https://bucket.s3.amazonaws.com/trips/*.parquet');
-- @end

-- >>> chapters/ch04-sql-fundamentals/4.3-dml-inserting-updating-and-deleting-2.sql
INSERT INTO riders FORMAT JSONEachRow
{"rider_id": 3, "name": "Maria Costa", "home_city": "Lisbon", "plan": "annual", "signup_date": "2026-07-20"}

-- >>> chapters/ch04-sql-fundamentals/4.3-dml-inserting-updating-and-deleting-3.sql
DELETE FROM riders WHERE rider_id = 2;

-- >>> chapters/ch04-sql-fundamentals/4.3-dml-inserting-updating-and-deleting-4.sql
-- As the book explains, this fails until lightweight updates are enabled for the table:
-- @expect-error 48
UPDATE riders SET plan = 'annual', updated_at = now() WHERE rider_id = 1;

-- >>> chapters/ch04-sql-fundamentals/4.3-dml-inserting-updating-and-deleting-5.sql
-- CORRECTION (in the book since 26 December 2026; see ERRATA.md): these two settings can only be set when a table is created;
-- ALTER TABLE ... MODIFY SETTING is refused. Recreate the table with them instead:
-- @expect-error 36
ALTER TABLE riders MODIFY SETTING
    enable_block_number_column = 1,
    enable_block_offset_column = 1;
CREATE TABLE riders_v2 AS riders
SETTINGS enable_block_number_column = 1, enable_block_offset_column = 1;
INSERT INTO riders_v2 SELECT * FROM riders;
EXCHANGE TABLES riders AND riders_v2;
DROP TABLE riders_v2;
UPDATE riders SET plan = 'annual', updated_at = now() WHERE rider_id = 1;

-- >>> chapters/ch04-sql-fundamentals/4.3-dml-inserting-updating-and-deleting-6.sql
ALTER TABLE trips UPDATE fare = fare * 1.05 WHERE city = 'Lisbon';
ALTER TABLE trips DELETE WHERE start_time < '2026-01-01';

-- >>> chapters/ch04-sql-fundamentals/4.4-filtering-and-aggregation-1.sql
SELECT city, count() AS trips, round(avg(duration_s) / 60, 1) AS avg_min
FROM trips
WHERE start_time >= '2026-12-01'
GROUP BY city
HAVING trips > 1000
ORDER BY trips DESC
LIMIT 5;

-- >>> chapters/ch04-sql-fundamentals/4.4-filtering-and-aggregation-2.sql
SELECT count() FROM trips
WHERE city IN ('Pune', 'Lisbon')
  AND toHour(start_time) BETWEEN 7 AND 9
  AND startsWith(vehicle_id, 'SC-');

-- >>> chapters/ch04-sql-fundamentals/4.4-filtering-and-aggregation-3.sql
SELECT vehicle_id, argMax(city, start_time) AS last_city
FROM trips
GROUP BY vehicle_id;

-- >>> chapters/ch04-sql-fundamentals/4.4-filtering-and-aggregation-4.sql
SELECT
    city,
    count()                                   AS all_trips,
    countIf(duration_s > 1800)                AS long_trips,
    sumIf(fare, toDayOfWeek(start_time) >= 6) AS weekend_revenue,
    uniqIf(vehicle_id, toHour(start_time) < 6) AS night_vehicles
FROM trips
GROUP BY city;

-- >>> chapters/ch04-sql-fundamentals/4.5-joins-1.sql
ALTER TABLE trips ADD COLUMN rider_id UInt32 DEFAULT trip_id % 2000000;

-- >>> chapters/ch04-sql-fundamentals/4.5-joins-2.sql
SELECT r.home_city, count() AS trips, sum(t.fare) AS revenue
FROM trips AS t
INNER JOIN riders AS r ON t.rider_id = r.rider_id
GROUP BY r.home_city;

-- >>> chapters/ch04-sql-fundamentals/4.5-joins-3.sql
-- For each trip, the vehicle's battery level from the most recent reading before it started
SELECT t.trip_id, t.start_time, v.battery_pct
FROM trips AS t
ASOF LEFT JOIN vehicle_telemetry AS v
    ON t.vehicle_id = v.vehicle_id AND t.start_time >= v.ts;

-- >>> chapters/ch04-sql-fundamentals/4.5-joins-4.sql
SELECT dictGet('city_dict', 'country', city) AS country, count()
FROM trips
GROUP BY country;

-- >>> chapters/ch04-sql-fundamentals/4.6-window-functions-1.sql
SELECT city, trip_id, duration_s
FROM
(
    SELECT city, trip_id, duration_s,
           row_number() OVER (PARTITION BY city ORDER BY duration_s DESC) AS rn
    FROM trips
    WHERE toDate(start_time) = '2026-12-01'
)
WHERE rn <= 3;

-- >>> chapters/ch04-sql-fundamentals/4.6-window-functions-2.sql
WITH daily AS
(
    SELECT toDate(start_time) AS day, count() AS trips
    FROM trips
    GROUP BY day
)
SELECT
    day,
    trips,
    sum(trips) OVER (ORDER BY day)                                   AS running_total,
    avg(trips) OVER (ORDER BY day ROWS BETWEEN 6 PRECEDING AND CURRENT ROW) AS avg_7d
FROM daily
ORDER BY day;

-- >>> chapters/ch04-sql-fundamentals/4.6-window-functions-3.sql
-- In the book this continues the previous query; the WITH clause is repeated here so it runs.
WITH daily AS (SELECT toDate(start_time) AS day, count() AS trips FROM trips GROUP BY day)
SELECT day, trips,
       trips - lagInFrame(trips) OVER (ORDER BY day ROWS BETWEEN 1 PRECEDING AND CURRENT ROW) AS change
FROM daily;

-- >>> chapters/ch04-sql-fundamentals/4.7-arrays-1.sql
SELECT
    [3, 1, 2]                       AS a,
    length(a)                       AS len,
    arraySort(a)                    AS sorted,
    has(a, 2)                       AS contains_two,
    arrayMap(x -> x * 10, a)        AS times_ten,
    arrayFilter(x -> x > 1, a)      AS above_one,
    arraySum(a)                     AS total;

-- >>> chapters/ch04-sql-fundamentals/4.7-arrays-2.sql
-- Each rider's cities, as an array
SELECT rider_id, groupUniqArray(city) AS cities
FROM trips
GROUP BY rider_id
LIMIT 5;

-- Expand tag arrays into one row per tag
SELECT trip_id, tag
FROM trips_with_tags
ARRAY JOIN tags AS tag;

-- >>> chapters/ch04-sql-fundamentals/4.7-arrays-3.sql
SELECT zones[1] AS from_zone, zones[-1] AS to_zone, count() AS trips
FROM trip_paths
GROUP BY from_zone, to_zone
ORDER BY trips DESC
LIMIT 10;

-- >>> chapters/ch04-sql-fundamentals/4.8-json-1.sql
CREATE TABLE app_events
(
    event_time DateTime64(3),
    event_type LowCardinality(String),
    payload    JSON
)
ENGINE = MergeTree
ORDER BY (event_type, event_time);

INSERT INTO app_events VALUES
(now64(3), 'unlock', '{"rider": {"id": 81734, "plan": "monthly"}, "vehicle": "SC-20931", "battery": 87}'),
(now64(3), 'payment', '{"rider": {"id": 81734}, "amount": 4.5, "currency": "EUR"}');

-- >>> chapters/ch04-sql-fundamentals/4.8-json-2.sql
SELECT payload.rider.id, payload.vehicle, payload.battery
FROM app_events
WHERE event_type = 'unlock';

-- >>> chapters/ch04-sql-fundamentals/4.8-json-3.sql
-- In the book this is a column definition only; here it is used in a table so it runs.
CREATE TABLE app_events_typed
(
    event_time DateTime64(3),
    event_type LowCardinality(String),
    payload JSON(rider.id UInt32, battery UInt8, SKIP debug)
)
ENGINE = MergeTree ORDER BY (event_type, event_time);

-- >>> chapters/ch04-sql-fundamentals/4.9-analytical-functions.sql
SELECT multiIf(duration_s < 300, 'short', duration_s < 1200, 'medium', 'long') AS trip_length,
       count()
FROM trips
GROUP BY trip_length;

-- >>> chapters/ch04-sql-fundamentals/lab-01.sql
SELECT city, argMax(hour, trips) AS busiest_hour, max(trips) AS trips_in_hour
FROM
(
    SELECT city, toHour(start_time) AS hour, count() AS trips
    FROM trips
    GROUP BY city, hour
)
GROUP BY city
ORDER BY city;

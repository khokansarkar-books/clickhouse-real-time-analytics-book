-- Chapter 9: Advanced SQL and Analytical Processing
-- Runnable version of the chapter's listings, in book order. Run: python run_all.py 9

-- Setup (not in the book): trips with rider_id, payments linked to trips, a sampled copy of trips,
-- vehicle telemetry, and app_events with rider_id, event_time and event_type (filled with the
-- lab's generator, so the section queries return data before the lab).
-- @include common/trips.sql
ALTER TABLE trips ADD COLUMN rider_id UInt32 DEFAULT trip_id % 2000000;
CREATE TABLE payments (payment_id String, trip_id UInt64, amount Decimal(10, 2))
ENGINE = MergeTree ORDER BY trip_id;
INSERT INTO payments SELECT concat('PAY-', toString(trip_id)), trip_id, fare FROM trips WHERE trip_id % 10 != 0;
CREATE TABLE trips_sampled AS trips
ENGINE = MergeTree PARTITION BY toYYYYMM(start_time)
ORDER BY (city, start_time, intHash32(trip_id)) SAMPLE BY intHash32(trip_id);
INSERT INTO trips_sampled SELECT * FROM trips;
CREATE TABLE vehicle_telemetry (vehicle_id String, ts DateTime64(3), battery_pct UInt8)
ENGINE = MergeTree ORDER BY (vehicle_id, ts);
INSERT INTO vehicle_telemetry SELECT concat('SC-', toString(number % 50000)),
    toDateTime64('2026-12-11 00:00:00', 3) + intDiv(number, 50000) * 600, 100 - intDiv(number, 50000)
FROM numbers(50000 * 20);
CREATE TABLE app_events
(
    rider_id UInt32, event_time DateTime, event_type LowCardinality(String)
)
ENGINE = MergeTree ORDER BY (rider_id, event_time);
INSERT INTO app_events
SELECT number % 50000, toDateTime('2026-12-01 00:00:00') + (number * 37) % (11 * 86400),
       ['app_open', 'vehicle_scanned', 'ride_started', 'ride_completed'][1 + least(3, toUInt8((number * 7919) % 10 / 3))]
FROM numbers(2000000);

-- >>> chapters/ch09-advanced-sql/9.1-advanced-joins.sql
SELECT t.city, sum(p.amount) AS collected
FROM trips AS t
INNER JOIN payments AS p ON t.trip_id = p.trip_id
GROUP BY t.city
SETTINGS join_algorithm = 'full_sorting_merge';

-- >>> chapters/ch09-advanced-sql/9.2-approximate-aggregation-1.sql
SELECT
    city,
    quantiles(0.5, 0.9, 0.99)(duration_s)        AS p50_p90_p99,
    -- CORRECTION (in the book since 26 December 2026; see ERRATA.md): quantileTDigest does not accept Decimal, so fare is converted.
    quantileTDigest(0.95)(toFloat64(fare))       AS p95_fare,
    quantileExact(0.95)(fare)                    AS p95_fare_exact
FROM trips
WHERE start_time >= today() - 30
GROUP BY city;

-- >>> chapters/ch09-advanced-sql/9.2-approximate-aggregation-2.sql
SELECT city, count() * 10 AS est_trips
FROM trips_sampled SAMPLE 0.1
GROUP BY city;

-- >>> chapters/ch09-advanced-sql/9.3-funnels-1.sql
SELECT
    level,
    count() AS riders
FROM
(
    SELECT
        rider_id,
        windowFunnel(1800)(               -- 30-minute window, in seconds
            event_time,
            event_type = 'app_open',
            event_type = 'vehicle_scanned',
            event_type = 'ride_started',
            event_type = 'ride_completed'
        ) AS level
    FROM app_events
    WHERE event_time >= '2026-12-01' AND event_time < '2026-12-08'
    GROUP BY rider_id
)
GROUP BY level
ORDER BY level;

-- >>> chapters/ch09-advanced-sql/9.3-funnels-2.sql
SELECT
    countIf(level >= 1) AS opened,
    countIf(level >= 2) AS scanned,
    countIf(level >= 3) AS started,
    countIf(level >= 4) AS completed,
    round(completed / opened * 100, 1) AS conversion_pct
-- In the book the inner query is elided; it is repeated here so the query runs.
FROM
(
    SELECT rider_id,
           windowFunnel(1800)(event_time, event_type = 'app_open', event_type = 'vehicle_scanned',
                              event_type = 'ride_started', event_type = 'ride_completed') AS level
    FROM app_events
    WHERE event_time >= '2026-12-01' AND event_time < '2026-12-08'
    GROUP BY rider_id
);

-- >>> chapters/ch09-advanced-sql/9.4-retention-and-cohorts-1.sql
SELECT
    sum(r[1]) AS week0,
    sum(r[2]) AS week1,
    sum(r[3]) AS week2,
    sum(r[4]) AS week3
FROM
(
    SELECT rider_id,
           retention(
               toStartOfWeek(start_time) = '2026-11-02',
               toStartOfWeek(start_time) = '2026-11-09',
               toStartOfWeek(start_time) = '2026-11-16',
               toStartOfWeek(start_time) = '2026-11-23'
           ) AS r
    FROM trips
    GROUP BY rider_id
);

-- >>> chapters/ch09-advanced-sql/9.4-retention-and-cohorts-2.sql
WITH first_week AS
(
    SELECT rider_id, min(toStartOfWeek(start_time)) AS cohort
    FROM trips GROUP BY rider_id
)
SELECT
    f.cohort,
    dateDiff('week', f.cohort, toStartOfWeek(t.start_time)) AS week_offset,
    uniq(t.rider_id) AS active_riders
FROM trips AS t
INNER JOIN first_week AS f USING (rider_id)
GROUP BY f.cohort, week_offset
ORDER BY f.cohort, week_offset;

-- >>> chapters/ch09-advanced-sql/9.5-time-series-analysis-1.sql
SELECT toStartOfInterval(start_time, INTERVAL 15 MINUTE) AS bucket,
       count() AS trips
FROM trips
WHERE city = 'Pune' AND start_time >= '2026-12-11' AND start_time < '2026-12-12'
GROUP BY bucket
ORDER BY bucket;

-- >>> chapters/ch09-advanced-sql/9.5-time-series-analysis-2.sql
SELECT toStartOfInterval(start_time, INTERVAL 15 MINUTE) AS bucket, count() AS trips
FROM trips
WHERE city = 'Pune' AND start_time >= '2026-12-11' AND start_time < '2026-12-12'
GROUP BY bucket
ORDER BY bucket WITH FILL
    FROM toDateTime('2026-12-11 00:00:00')
    TO   toDateTime('2026-12-12 00:00:00')
    STEP INTERVAL 15 MINUTE;

-- >>> chapters/ch09-advanced-sql/9.5-time-series-analysis-3.sql
WITH daily AS
(
    SELECT toDate(start_time) AS day, count() AS trips
    FROM trips GROUP BY day
)
SELECT
    day,
    trips,
    avg(trips) OVER (ORDER BY day ROWS BETWEEN 6 PRECEDING AND CURRENT ROW) AS avg_7d,
    trips - lagInFrame(trips, 7) OVER (ORDER BY day ROWS BETWEEN 7 PRECEDING AND CURRENT ROW) AS vs_last_week
FROM daily
ORDER BY day;

-- >>> chapters/ch09-advanced-sql/9.5-time-series-analysis-4.sql
WITH hourly AS
(
    SELECT toStartOfHour(start_time) AS hour, count() AS trips
    FROM trips WHERE city = 'Pune' GROUP BY hour
),
stats AS
(
    SELECT hour, trips,
           avg(trips)       OVER w AS mean_24h,
           stddevPop(trips) OVER w AS sd_24h
    FROM hourly
    WINDOW w AS (ORDER BY hour ROWS BETWEEN 24 PRECEDING AND 1 PRECEDING)
)
SELECT hour, trips, round(mean_24h) AS expected
FROM stats
WHERE sd_24h > 0 AND abs(trips - mean_24h) > 3 * sd_24h
ORDER BY hour;

-- >>> chapters/ch09-advanced-sql/9.6-sessionization-1.sql
WITH
    marked AS
    (
        SELECT
            rider_id,
            event_time,
            event_type,
            dateDiff('second',
                     lagInFrame(event_time) OVER w,
                     event_time) AS gap_s,
            row_number() OVER w = 1 OR gap_s > 1800 AS is_start
        FROM app_events
        WHERE event_time >= '2026-12-11' AND event_time < '2026-12-12'
        WINDOW w AS (PARTITION BY rider_id ORDER BY event_time
                     ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW)
    ),
    sessioned AS
    (
        SELECT *,
               sum(is_start) OVER (PARTITION BY rider_id ORDER BY event_time
                                   ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS session_no
        FROM marked
    )
SELECT
    rider_id,
    session_no,
    min(event_time)                          AS session_start,
    dateDiff('second', min(event_time), max(event_time)) AS duration_s,
    count()                                  AS events,
    countIf(event_type = 'ride_started') > 0 AS started_ride
FROM sessioned
GROUP BY rider_id, session_no;

-- >>> chapters/ch09-advanced-sql/9.6-sessionization-2.sql
SELECT
    rider_id,
    arraySort(groupArray(event_time)) AS times,
    arrayMap((t, i) -> i = 1 OR dateDiff('second', times[i - 1], t) > 1800,
             times, arrayEnumerate(times)) AS starts,
    arraySum(starts) AS sessions
FROM app_events
WHERE event_time >= '2026-12-11' AND event_time < '2026-12-12'
GROUP BY rider_id;

-- >>> chapters/ch09-advanced-sql/9.7-analytical-query-patterns-1.sql
SELECT city, vehicle_id, count() AS trips
FROM trips
WHERE start_time >= today() - 7
GROUP BY city, vehicle_id
ORDER BY city, trips DESC
LIMIT 3 BY city;

-- >>> chapters/ch09-advanced-sql/9.7-analytical-query-patterns-2.sql
SELECT vehicle_id, argMax(battery_pct, ts) AS battery, max(ts) AS as_of
FROM vehicle_telemetry
GROUP BY vehicle_id;

-- >>> chapters/ch09-advanced-sql/9.7-analytical-query-patterns-3.sql
SELECT
    toDate(start_time) AS day,
    sumIf(fare, city = 'Pune')   AS pune,
    sumIf(fare, city = 'Berlin') AS berlin,
    sumIf(fare, city = 'Lisbon') AS lisbon
FROM trips
GROUP BY day
ORDER BY day;

-- >>> chapters/ch09-advanced-sql/9.7-analytical-query-patterns-4.sql
SELECT city, count() AS trips,
       round(trips / sum(trips) OVER () * 100, 1) AS share_pct
FROM trips
GROUP BY city
ORDER BY trips DESC;

-- >>> chapters/ch09-advanced-sql/9.7-analytical-query-patterns-5.sql
SELECT intDiv(duration_s, 300) * 5 AS minutes_from, count() AS trips
FROM trips
GROUP BY minutes_from
ORDER BY minutes_from;

-- >>> chapters/ch09-advanced-sql/lab-01.sql
CREATE TABLE app_events_flat
(
    rider_id UInt32, event_time DateTime, event_type LowCardinality(String)
)
ENGINE = MergeTree ORDER BY (rider_id, event_time);

INSERT INTO app_events_flat
SELECT
    number % 50000 AS rider_id,
    toDateTime('2026-12-01 00:00:00') + (number * 37) % (7 * 86400) AS event_time,
    ['app_open', 'vehicle_scanned', 'ride_started', 'ride_completed'][
        1 + least(3, toUInt8((number * 7919) % 10 / 3))] AS event_type
FROM numbers(2000000);

-- 1. The four-step funnel on app_events_flat, with overall conversion
SELECT countIf(level >= 1) AS opened, countIf(level >= 4) AS completed,
       round(completed / opened * 100, 1) AS conversion_pct
FROM
(
    SELECT rider_id,
           windowFunnel(1800)(event_time, event_type = 'app_open', event_type = 'vehicle_scanned',
                              event_type = 'ride_started', event_type = 'ride_completed') AS level
    FROM app_events_flat GROUP BY rider_id
);

-- 2. The same with a 5-minute window
SELECT countIf(level >= 1) AS opened, countIf(level >= 4) AS completed,
       round(completed / opened * 100, 1) AS conversion_pct
FROM
(
    SELECT rider_id,
           windowFunnel(300)(event_time, event_type = 'app_open', event_type = 'vehicle_scanned',
                             event_type = 'ride_started', event_type = 'ride_completed') AS level
    FROM app_events_flat GROUP BY rider_id
);

-- 3. Sessions with the window-function method: average length and events per session
WITH
    marked AS
    (
        SELECT rider_id, event_time,
               dateDiff('second', lagInFrame(event_time) OVER w, event_time) AS gap_s,
               row_number() OVER w = 1 OR gap_s > 1800 AS is_start
        FROM app_events_flat
        WINDOW w AS (PARTITION BY rider_id ORDER BY event_time ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW)
    ),
    sessioned AS
    (
        SELECT *, sum(is_start) OVER (PARTITION BY rider_id ORDER BY event_time
                                      ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS session_no
        FROM marked
    )
SELECT round(avg(duration_s) / 60, 1) AS avg_session_minutes, round(avg(events), 1) AS avg_events
FROM
(
    SELECT rider_id, session_no, dateDiff('second', min(event_time), max(event_time)) AS duration_s, count() AS events
    FROM sessioned GROUP BY rider_id, session_no
);

-- 4. Top 3 vehicles per city over the last 7 days of the sample data
SELECT city, vehicle_id, count() AS trips
FROM trips
WHERE start_time >= toDateTime('2026-12-31 23:59:59') - INTERVAL 7 DAY
GROUP BY city, vehicle_id
ORDER BY city, trips DESC
LIMIT 3 BY city;

-- 5. The hourly anomaly query for Pune, before and after a burst of 5,000 extra trips in one hour
INSERT INTO trips (trip_id, city, vehicle_id, start_time, duration_s, fare, rider_id)
SELECT 50000000 + number, 'Pune', concat('SC-', toString(number % 50000)),
       toDateTime('2026-12-11 18:00:00') + number % 3600, 600, 5.00, number
FROM numbers(5000);
WITH hourly AS
(
    SELECT toStartOfHour(start_time) AS hour, count() AS trips
    FROM trips WHERE city = 'Pune' GROUP BY hour
),
stats AS
(
    SELECT hour, trips, avg(trips) OVER w AS mean_24h, stddevPop(trips) OVER w AS sd_24h
    FROM hourly
    WINDOW w AS (ORDER BY hour ROWS BETWEEN 24 PRECEDING AND 1 PRECEDING)
)
SELECT hour, trips, round(mean_24h) AS expected
FROM stats
WHERE sd_24h > 0 AND abs(trips - mean_24h) > 3 * sd_24h
ORDER BY hour;

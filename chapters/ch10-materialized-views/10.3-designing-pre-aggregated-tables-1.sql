-- Mastering ClickHouse, Chapter 10: Section 10.3 (Step 3. Create the target table and the view)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

CREATE TABLE trips_hourly_agg
(
    city           LowCardinality(String),
    vehicle_model  LowCardinality(String),
    hour           DateTime,
    trips          SimpleAggregateFunction(sum, UInt64),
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

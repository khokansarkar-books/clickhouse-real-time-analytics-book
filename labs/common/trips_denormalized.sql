-- Lumen Rides sample data: the denormalized trips table from Section 6.5 (rider plan and vehicle
-- model copied into each trip), with 2 million generated trips from 1 October to 31 December 2026.
CREATE TABLE IF NOT EXISTS trips
(
    trip_id        UInt64,
    rider_id       UInt32,
    rider_plan     LowCardinality(String),
    city           LowCardinality(String),
    vehicle_id     String,
    vehicle_model  LowCardinality(String),
    start_time     DateTime,
    duration_s     UInt32,
    fare           Decimal(10, 2)
)
ENGINE = MergeTree
PARTITION BY toYYYYMM(start_time)
ORDER BY (city, toStartOfDay(start_time), vehicle_model, start_time);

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

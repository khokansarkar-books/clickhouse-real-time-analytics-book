-- Mastering ClickHouse, Chapter 6: Section 6.5 (Option 1: denormalize at insert time)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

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

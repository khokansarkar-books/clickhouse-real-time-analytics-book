-- Mastering ClickHouse, Chapter 12: Section 12.2
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

CREATE TABLE trips_local ON CLUSTER lumen_cluster
(
    trip_id UInt64, rider_id UInt32, city LowCardinality(String),
    vehicle_id String, vehicle_model LowCardinality(String),
    start_time DateTime, duration_s UInt32, fare Decimal(10, 2)
)
ENGINE = ReplicatedMergeTree('/clickhouse/tables/{shard}/lumen/trips_local', '{replica}')
PARTITION BY toYYYYMM(start_time)
ORDER BY (city, toStartOfDay(start_time), vehicle_model, start_time);

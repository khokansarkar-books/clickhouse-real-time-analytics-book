-- Mastering ClickHouse, Chapter 13: Lab: A daily pipeline for Lumen Rides
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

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

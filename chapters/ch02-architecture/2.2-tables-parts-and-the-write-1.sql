-- Mastering ClickHouse, Chapter 2: Section 2.2
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

CREATE TABLE trips
(
    trip_id     UInt64,
    city        LowCardinality(String),
    vehicle_id  String,
    start_time  DateTime,
    duration_s  UInt32,
    fare        Decimal(10, 2)
)
ENGINE = MergeTree
PARTITION BY toYYYYMM(start_time)
ORDER BY (city, start_time);

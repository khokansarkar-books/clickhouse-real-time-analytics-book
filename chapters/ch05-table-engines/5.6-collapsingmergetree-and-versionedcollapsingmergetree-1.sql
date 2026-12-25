-- Mastering ClickHouse, Chapter 5: Section 5.6 (An example: rides in progress)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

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

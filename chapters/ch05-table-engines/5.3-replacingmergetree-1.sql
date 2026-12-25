-- Mastering ClickHouse, Chapter 5: Section 5.3
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

CREATE TABLE vehicles
(
    vehicle_id   String,
    model        LowCardinality(String),
    city         LowCardinality(String),
    status       LowCardinality(String),
    battery_pct  UInt8,
    updated_at   DateTime64(3),
    is_deleted   UInt8 DEFAULT 0
)
ENGINE = ReplacingMergeTree(updated_at, is_deleted)
ORDER BY vehicle_id;

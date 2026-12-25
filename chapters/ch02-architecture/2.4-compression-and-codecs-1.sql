-- Mastering ClickHouse, Chapter 2: Section 2.4 (Specialized codecs)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

CREATE TABLE vehicle_telemetry
(
    vehicle_id  LowCardinality(String),
    ts          DateTime64(3) CODEC(DoubleDelta, ZSTD(1)),
    battery_pct UInt8         CODEC(T64, ZSTD(1)),
    speed_kmh   Float32       CODEC(Gorilla, ZSTD(1))
)
ENGINE = MergeTree
ORDER BY (vehicle_id, ts);

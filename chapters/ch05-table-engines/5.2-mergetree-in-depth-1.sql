-- Mastering ClickHouse, Chapter 5: Section 5.2
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

CREATE TABLE vehicle_telemetry
(
    vehicle_id   LowCardinality(String),
    ts           DateTime64(3) CODEC(DoubleDelta, ZSTD(1)),
    lat          Float64,
    lon          Float64,
    battery_pct  UInt8,
    speed_kmh    Float32,
    INDEX idx_battery battery_pct TYPE minmax GRANULARITY 4
)
ENGINE = MergeTree
PARTITION BY toYYYYMM(ts)
PRIMARY KEY (vehicle_id, toStartOfHour(ts))
ORDER BY (vehicle_id, toStartOfHour(ts), ts)
TTL toDateTime(ts) + INTERVAL 90 DAY DELETE
SETTINGS index_granularity = 8192;

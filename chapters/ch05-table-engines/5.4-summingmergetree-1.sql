-- Mastering ClickHouse, Chapter 5: Section 5.4
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

CREATE TABLE city_hourly_revenue
(
    city      LowCardinality(String),
    hour      DateTime,
    trips     UInt64,
    revenue   Decimal(18, 2),
    minutes   UInt64
)
ENGINE = SummingMergeTree((trips, revenue, minutes))
ORDER BY (city, hour);

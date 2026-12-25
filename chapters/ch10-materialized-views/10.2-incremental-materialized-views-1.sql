-- Mastering ClickHouse, Chapter 10: Section 10.2 (The recommended form: TO a target table)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

-- Target table
CREATE TABLE city_hourly_revenue
(
    city    LowCardinality(String),
    hour    DateTime,
    trips   UInt64,
    revenue Decimal(18, 2)
)
ENGINE = SummingMergeTree
ORDER BY (city, hour);

-- View
CREATE MATERIALIZED VIEW city_hourly_revenue_mv TO city_hourly_revenue AS
SELECT city, toStartOfHour(start_time) AS hour, count() AS trips, sum(fare) AS revenue
FROM trips
GROUP BY city, hour;

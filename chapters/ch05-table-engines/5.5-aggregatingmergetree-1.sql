-- Mastering ClickHouse, Chapter 5: Section 5.5 (An example: daily riders per city)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

CREATE TABLE city_daily_stats
(
    city          LowCardinality(String),
    day           Date,
    riders        AggregateFunction(uniq, UInt32),
    avg_duration  AggregateFunction(avg, UInt32),
    p95_fare      AggregateFunction(quantile(0.95), Decimal(10, 2)),
    trips         SimpleAggregateFunction(sum, UInt64)
)
ENGINE = AggregatingMergeTree
ORDER BY (city, day);

-- Mastering ClickHouse, Chapter 10: Section 10.4 (Syntax)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

CREATE MATERIALIZED VIEW top_riders_mv
REFRESH EVERY 1 HOUR
TO top_riders AS
SELECT rider_id, count() AS trips_30d, sum(fare) AS spend_30d
FROM trips
WHERE start_time >= now() - INTERVAL 30 DAY
GROUP BY rider_id
ORDER BY spend_30d DESC
LIMIT 1000;

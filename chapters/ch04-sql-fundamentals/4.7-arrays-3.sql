-- Mastering ClickHouse, Chapter 4: Section 4.7 (A practical example: trip paths)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT zones[1] AS from_zone, zones[-1] AS to_zone, count() AS trips
FROM trip_paths
GROUP BY from_zone, to_zone
ORDER BY trips DESC
LIMIT 10;

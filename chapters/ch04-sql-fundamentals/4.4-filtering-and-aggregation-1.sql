-- Mastering ClickHouse, Chapter 4: Section 4.4
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT city, count() AS trips, round(avg(duration_s) / 60, 1) AS avg_min
FROM trips
WHERE start_time >= '2026-12-01'
GROUP BY city
HAVING trips > 1000
ORDER BY trips DESC
LIMIT 5;

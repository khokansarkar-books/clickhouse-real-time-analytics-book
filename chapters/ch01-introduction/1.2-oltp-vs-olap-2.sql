-- Mastering ClickHouse, Chapter 1: Section 1.2
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT city,
       toStartOfHour(start_time) AS hour,
       count() AS trips,
       avg(duration_s) AS avg_duration
FROM trips
WHERE start_time >= now() - INTERVAL 7 DAY
GROUP BY city, hour
ORDER BY city, hour;

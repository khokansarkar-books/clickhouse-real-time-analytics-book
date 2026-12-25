-- Mastering ClickHouse, Chapter 5: Hands-on lab: watch the engines work
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT city, toStartOfWeek(start_time) AS week, uniq(rider_id)
FROM trips
GROUP BY city, week
ORDER BY city, week;

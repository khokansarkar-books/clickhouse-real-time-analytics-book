-- Mastering ClickHouse, Chapter 4: Hands-on lab: answer Lumen Rides questions with SQL
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT city, argMax(hour, trips) AS busiest_hour, max(trips) AS trips_in_hour
FROM
(
    SELECT city, toHour(start_time) AS hour, count() AS trips
    FROM trips
    GROUP BY city, hour
)
GROUP BY city
ORDER BY city;

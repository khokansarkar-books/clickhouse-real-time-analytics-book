-- Mastering ClickHouse, Chapter 4: Section 4.4 (Aggregate functions)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT vehicle_id, argMax(city, start_time) AS last_city
FROM trips
GROUP BY vehicle_id;

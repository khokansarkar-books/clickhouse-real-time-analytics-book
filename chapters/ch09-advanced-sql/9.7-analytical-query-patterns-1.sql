-- Mastering ClickHouse, Chapter 9: Section 9.7 (Top N per group: LIMIT BY)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT city, vehicle_id, count() AS trips
FROM trips
WHERE start_time >= today() - 7
GROUP BY city, vehicle_id
ORDER BY city, trips DESC
LIMIT 3 BY city;

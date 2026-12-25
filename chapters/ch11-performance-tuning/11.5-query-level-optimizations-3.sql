-- Mastering ClickHouse, Chapter 11: Section 11.5 (Read in order and stop early)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

-- The 100 most recent Pune trips: reads only the last granules
SELECT trip_id, start_time, fare
FROM trips
WHERE city = 'Pune'
ORDER BY city, start_time DESC
LIMIT 100;

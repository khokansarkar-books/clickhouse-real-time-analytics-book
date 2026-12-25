-- Mastering ClickHouse, Chapter 5: Section 5.3 (Querying before merges finish)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT vehicle_id,
       argMax(status, updated_at)      AS status,
       argMax(battery_pct, updated_at) AS battery_pct
FROM vehicles
WHERE city = 'Pune'
GROUP BY vehicle_id
HAVING argMax(is_deleted, updated_at) = 0;

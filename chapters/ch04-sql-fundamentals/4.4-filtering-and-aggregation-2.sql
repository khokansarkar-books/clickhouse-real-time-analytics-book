-- Mastering ClickHouse, Chapter 4: Section 4.4 (Filtering)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT count() FROM trips
WHERE city IN ('Pune', 'Lisbon')
  AND toHour(start_time) BETWEEN 7 AND 9
  AND startsWith(vehicle_id, 'SC-');

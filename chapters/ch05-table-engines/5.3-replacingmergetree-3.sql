-- Mastering ClickHouse, Chapter 5: Section 5.3 (Querying before merges finish)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT vehicle_id, status, battery_pct
FROM vehicles FINAL
WHERE city = 'Pune';

-- Mastering ClickHouse, Chapter 5: Section 5.3 (Querying before merges finish)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT * FROM vehicles
ORDER BY updated_at DESC
LIMIT 1 BY vehicle_id;

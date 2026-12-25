-- Mastering ClickHouse, Chapter 2: Hands-on lab: look inside a table
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

EXPLAIN indexes = 1
SELECT count() FROM trips WHERE vehicle_id = 'SC-42';

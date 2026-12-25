-- Mastering ClickHouse, Chapter 10: Section 10.5 (Checking that a projection is used)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

EXPLAIN indexes = 1
SELECT city, count() FROM trips WHERE start_time >= today() - 30 GROUP BY city;

-- Mastering ClickHouse, Chapter 16: Section 16.2
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT database, table, partition, count() AS parts
FROM system.parts
WHERE active
GROUP BY database, table, partition
ORDER BY parts DESC
LIMIT 10;

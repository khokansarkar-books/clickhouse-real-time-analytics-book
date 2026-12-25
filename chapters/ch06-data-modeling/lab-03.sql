-- Mastering ClickHouse, Chapter 6: Hands-on lab: measure the effect of the ordering key
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT table, formatReadableSize(sum(bytes_on_disk)) AS size
FROM system.parts
WHERE active AND table LIKE 'trips_by_%'
GROUP BY table;

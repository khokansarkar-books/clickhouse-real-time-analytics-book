-- Mastering ClickHouse, Chapter 2: Section 2.2 (Background merges)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT partition, name, rows, formatReadableSize(bytes_on_disk) AS size, level
FROM system.parts
WHERE table = 'trips' AND active
ORDER BY name;

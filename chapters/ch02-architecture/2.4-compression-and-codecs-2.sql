-- Mastering ClickHouse, Chapter 2: Section 2.4 (Measuring compression)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT name,
       formatReadableSize(data_compressed_bytes)   AS compressed,
       formatReadableSize(data_uncompressed_bytes) AS uncompressed,
       round(data_uncompressed_bytes / data_compressed_bytes, 1) AS ratio
FROM system.columns
WHERE table = 'trips'
ORDER BY data_compressed_bytes DESC;

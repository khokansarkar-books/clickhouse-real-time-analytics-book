-- Mastering ClickHouse, Chapter 18: Section 18.2
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT city, count() AS trips
FROM icebergS3('https://lumen-lake.s3.amazonaws.com/warehouse/trips/', '<key>', '<secret>')
WHERE start_time >= '2025-01-01'
GROUP BY city;

SELECT count() FROM deltaLake('https://lumen-lake.s3.amazonaws.com/delta/payments/');

-- Mastering ClickHouse, Chapter 18: Lab: Lake tables from ClickHouse
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT count()
FROM icebergS3('https://datasets-documentation.s3.amazonaws.com/lake_formats/iceberg/');

-- Mastering ClickHouse, Chapter 18: Section 18.2
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

CREATE TABLE lake.trips_history
ENGINE = IcebergS3('https://lumen-lake.s3.amazonaws.com/warehouse/trips/', '<key>', '<secret>');

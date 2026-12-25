-- Mastering ClickHouse, Chapter 18: Section 18.3
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SET allow_insert_into_iceberg = 1;

CREATE TABLE lake.city_daily
(city String, day Date, trips UInt64, revenue Decimal(18, 2))
ENGINE = IcebergS3('https://lumen-lake.s3.amazonaws.com/warehouse/city_daily/', '<key>', '<secret>');

INSERT INTO lake.city_daily SELECT * FROM lumen.mart_city_daily WHERE day = yesterday();

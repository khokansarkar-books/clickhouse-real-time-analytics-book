-- Mastering ClickHouse, Chapter 18: Lab: Lake tables from ClickHouse
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SET allow_insert_into_iceberg = 1;

CREATE TABLE default.city_daily_lake
(city String, day Date, trips UInt64, revenue Decimal(18, 2))
ENGINE = IcebergLocal('/var/lib/clickhouse/user_files/lake/city_daily/');

INSERT INTO default.city_daily_lake VALUES
    ('Paris', '2026-12-10', 41200, 286400.50), ('Berlin', '2026-12-10', 38900, 251800.00);

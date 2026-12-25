-- Mastering ClickHouse, Chapter 18: Lab: Lake tables from ClickHouse
-- Contains a placeholder: replace <the value you noted> before running.
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

INSERT INTO default.city_daily_lake VALUES
    ('Paris', '2026-12-11', 43050, 299100.00), ('Berlin', '2026-12-11', 40020, 262300.25);

DELETE FROM default.city_daily_lake WHERE city = 'Berlin' AND day = '2026-12-10';

SELECT * FROM default.city_daily_lake ORDER BY day, city;

SELECT * FROM default.city_daily_lake ORDER BY day, city
SETTINGS iceberg_timestamp_ms = <the value you noted>;

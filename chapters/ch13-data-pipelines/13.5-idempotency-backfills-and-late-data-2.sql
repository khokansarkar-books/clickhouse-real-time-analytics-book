-- Mastering ClickHouse, Chapter 13: Section 13.5 (Idempotent transformations: replace, don't add)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

-- 1. Build the month into an empty table with the same structure
CREATE TABLE lumen.mart_city_daily_build AS lumen.mart_city_daily;

INSERT INTO lumen.mart_city_daily_build
SELECT city, toDate(start_time) AS day, count(), sum(fare)
FROM lumen.stg_trips
WHERE toYYYYMM(start_time) = 202612
GROUP BY city, day;

-- 2. Atomically replace that partition in the real table
ALTER TABLE lumen.mart_city_daily
REPLACE PARTITION 202612 FROM lumen.mart_city_daily_build;

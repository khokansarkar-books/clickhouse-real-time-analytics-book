-- Mastering ClickHouse, Chapter 13: Lab: A daily pipeline for Lumen Rides
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

CREATE TABLE lumen.mart_city_daily_batch
(city LowCardinality(String), day Date, trips UInt64, revenue Decimal(38, 2))
ENGINE = MergeTree PARTITION BY day ORDER BY (city, day);

CREATE TABLE lumen.mart_build AS lumen.mart_city_daily_batch;

-- run this block twice
TRUNCATE TABLE lumen.mart_build;
INSERT INTO lumen.mart_build
SELECT city, toDate(start_time) AS day, count(), sum(fare)
FROM lumen.stg_trips WHERE toDate(start_time) = '2026-12-05'
GROUP BY city, day;
ALTER TABLE lumen.mart_city_daily_batch
REPLACE PARTITION ID '20261205' FROM lumen.mart_build;

SELECT sum(trips), sum(revenue) FROM lumen.mart_city_daily_batch;

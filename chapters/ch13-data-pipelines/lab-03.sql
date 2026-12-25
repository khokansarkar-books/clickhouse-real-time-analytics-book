-- Mastering ClickHouse, Chapter 13: Lab: A daily pipeline for Lumen Rides
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

CREATE TABLE lumen.stg_trips
(trip_id UInt64, rider_id UInt32, city LowCardinality(String),
 start_time DateTime, end_time DateTime, fare Decimal(10, 2))
ENGINE = MergeTree ORDER BY (city, start_time);

CREATE TABLE lumen.mart_city_daily
(city LowCardinality(String), day Date, trips UInt64, revenue Decimal(38, 2))
ENGINE = MergeTree ORDER BY (city, day);

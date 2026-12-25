-- Mastering ClickHouse, Chapter 15: Lab: Secure the Lumen Rides warehouse
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

CREATE DATABASE IF NOT EXISTS lumen;

CREATE TABLE lumen.riders
(rider_id UInt32, name String COMMENT 'PII', email String COMMENT 'PII',
 phone String COMMENT 'PII', home_city LowCardinality(String), plan LowCardinality(String))
ENGINE = MergeTree ORDER BY rider_id;

INSERT INTO lumen.riders
SELECT number, concat('Rider ', toString(number)), concat('rider', toString(number), '@example.com'),
       concat('+3361234', leftPad(toString(number % 10000), 4, '0')),
       ['Berlin', 'Paris', 'Austin', 'Lisbon'][number % 4 + 1], ['pay-as-you-go', 'monthly'][number % 2 + 1]
FROM numbers(100000);

CREATE TABLE lumen.trips
(trip_id UInt64, rider_id UInt32, city LowCardinality(String), start_time DateTime, fare Decimal(10, 2))
ENGINE = MergeTree ORDER BY (city, start_time);

INSERT INTO lumen.trips
SELECT number, number % 100000, ['Berlin', 'Paris', 'Austin', 'Lisbon'][number % 4 + 1],
       now() - toIntervalSecond(number % 2592000), round(1 + (number % 3000) / 100, 2)
FROM numbers(1000000);

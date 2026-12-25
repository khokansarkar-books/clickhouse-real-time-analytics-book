-- Mastering ClickHouse, Chapter 14: Lab: ClickHouse on Kubernetes with the official operator
-- Contains a placeholder: replace '<cluster>' before running.
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

CREATE DATABASE lumen ON CLUSTER '<cluster>';

CREATE TABLE lumen.trips ON CLUSTER '<cluster>'
(trip_id UInt64, city LowCardinality(String), start_time DateTime, fare Decimal(10, 2))
ENGINE = ReplicatedMergeTree('/clickhouse/tables/{shard}/lumen/trips', '{replica}')
ORDER BY (city, start_time);

INSERT INTO lumen.trips
SELECT number, ['Berlin', 'Paris', 'Austin', 'Lisbon'][number % 4 + 1],
       now() - toIntervalSecond(number % 2592000), round(1 + (number % 3000) / 100, 2)
FROM numbers(5000000);

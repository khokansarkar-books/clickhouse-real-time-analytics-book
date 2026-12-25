-- Lumen Rides sample data: the trips table from Section 2.2, filled with the generator
-- from the Chapter 2 lab (2 million rows here instead of 20 million, so each lab starts fast).
-- Trips run from 1 October to 31 December 2026 in five cities.
CREATE TABLE IF NOT EXISTS trips
(
    trip_id     UInt64,
    city        LowCardinality(String),
    vehicle_id  String,
    start_time  DateTime,
    duration_s  UInt32,
    fare        Decimal(10, 2)
)
ENGINE = MergeTree
PARTITION BY toYYYYMM(start_time)
ORDER BY (city, start_time);

INSERT INTO trips
SELECT
    number AS trip_id,
    ['Pune','Berlin','Austin','Lisbon','Seoul'][number % 5 + 1] AS city,
    concat('SC-', toString(number % 50000)) AS vehicle_id,
    toDateTime('2026-10-01 00:00:00') + ((number * 3967) % (92 * 86400)) AS start_time,
    120 + (number * 7919) % 1800 AS duration_s,
    round(1 + ((number * 104729) % 2000) / 100, 2) AS fare
FROM numbers(2000000);

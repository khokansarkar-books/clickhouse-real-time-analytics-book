-- Mastering ClickHouse, Chapter 2: Hands-on lab: look inside a table
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

INSERT INTO trips
SELECT
    number AS trip_id,
    ['Pune','Berlin','Austin','Lisbon','Seoul'][number % 5 + 1] AS city,
    concat('SC-', toString(number % 50000)) AS vehicle_id,
    toDateTime('2026-10-01 00:00:00') + (number % (92 * 86400)) AS start_time,
    120 + (number * 7919) % 1800 AS duration_s,
    round(1 + ((number * 104729) % 2000) / 100, 2) AS fare
FROM numbers(20000000);

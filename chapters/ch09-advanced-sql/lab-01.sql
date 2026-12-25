-- Mastering ClickHouse, Chapter 9: Hands-on lab: product analytics for Lumen Rides
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

CREATE TABLE app_events_flat
(
    rider_id UInt32, event_time DateTime, event_type LowCardinality(String)
)
ENGINE = MergeTree ORDER BY (rider_id, event_time);

INSERT INTO app_events_flat
SELECT
    number % 50000 AS rider_id,
    toDateTime('2026-12-01 00:00:00') + (number * 37) % (7 * 86400) AS event_time,
    ['app_open', 'vehicle_scanned', 'ride_started', 'ride_completed'][
        1 + least(3, toUInt8((number * 7919) % 10 / 3))] AS event_type
FROM numbers(2000000);

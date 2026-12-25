-- Mastering ClickHouse, Chapter 13: Lab: A daily pipeline for Lumen Rides
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

INSERT INTO lumen.raw_trip_events (trip_id, rider_id, city, event_type, event_time, fare)
SELECT trip_id, rider_id, city, event_type, event_time, fare
FROM lumen.raw_trip_events WHERE trip_id < 1000;

INSERT INTO lumen.raw_trip_events (trip_id, rider_id, city, event_type, event_time, fare)
SELECT 5000000 + number, number, 'Paris', 'end', toDateTime('2026-12-03 18:00:00'), 12.50
FROM numbers(500);

-- Mastering ClickHouse, Chapter 13: Lab: A daily pipeline for Lumen Rides
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

INSERT INTO lumen.raw_trip_events (trip_id, rider_id, city, event_type, event_time, fare)
SELECT intDiv(number, 2) AS t,
       (t * 7919) % 2000000,
       ['Berlin', 'Paris', 'Austin', 'Lisbon'][t % 4 + 1],
       if(number % 2 = 0, 'start', 'end'),
       toDateTime('2026-12-01 00:00:00') + (t * 37) % (11 * 86400) + if(number % 2 = 0, 0, 600),
       if(number % 2 = 0, 0, round(1 + (t % 3000) / 100, 2))
FROM numbers(2000000);

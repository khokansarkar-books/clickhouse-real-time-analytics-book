-- Mastering ClickHouse, Chapter 13: Lab: A daily pipeline for Lumen Rides
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT
    (SELECT count() FROM lumen.stg_trips WHERE fare < 0)               AS negative_fares,
    (SELECT count() FROM lumen.stg_trips WHERE end_time < start_time)  AS bad_durations,
    (SELECT uniqExact(trip_id) FROM lumen.raw_trip_events)
      - (SELECT count() FROM lumen.stg_trips)                          AS missing_trips,
    (SELECT dateDiff('minute', max(inserted_at), now())
       FROM lumen.raw_trip_events)                                     AS minutes_since_last_load;

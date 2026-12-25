-- Mastering ClickHouse, Chapter 13: Section 13.2 (Refreshable materialized views)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

CREATE MATERIALIZED VIEW lumen.stg_trips_mv
REFRESH EVERY 15 MINUTE
TO lumen.stg_trips AS
SELECT trip_id,
       argMax(rider_id, event_time)   AS rider_id,
       argMax(city, event_time)       AS city,
       min(event_time)                AS start_time,
       max(event_time)                AS end_time,
       argMax(fare, event_time)       AS fare
FROM lumen.raw_trip_events
GROUP BY trip_id;

-- Mastering ClickHouse, Chapter 8: Section 8.3
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

CREATE MATERIALIZED VIEW trip_events_mv TO trips AS
SELECT trip_id, rider_id, city, vehicle_id,
       toDateTime(start_time) AS start_time, duration_s, fare
FROM trip_events_queue
WHERE event = 'completed';

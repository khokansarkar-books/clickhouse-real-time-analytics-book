-- Mastering ClickHouse, Chapter 8: Section 8.4 (Filtering and enriching)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

CREATE MATERIALIZED VIEW trip_events_enriched_mv TO trips AS
SELECT
    trip_id, rider_id, city, vehicle_id,
    dictGet('vehicles_dict', 'model', vehicle_id) AS vehicle_model,
    dictGet('riders_dict',   'plan',  rider_id)   AS rider_plan,
    toDateTime(start_time) AS start_time, duration_s, fare
FROM trip_events_queue
WHERE event = 'completed' AND fare >= 0;

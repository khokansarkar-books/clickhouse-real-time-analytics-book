-- Mastering ClickHouse, Chapter 18: Section 18.4 (Accelerating lake data)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

CREATE MATERIALIZED VIEW lumen.rider_history_mv
REFRESH EVERY 1 DAY
TO lumen.rider_history AS
SELECT rider_id, count() AS lifetime_trips, sum(fare) AS lifetime_spend, min(start_time) AS first_trip
FROM lake.trips_history
GROUP BY rider_id;

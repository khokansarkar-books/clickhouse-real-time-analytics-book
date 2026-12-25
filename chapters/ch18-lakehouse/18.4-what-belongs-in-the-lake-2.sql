-- Mastering ClickHouse, Chapter 18: Section 18.4 (Hot and cold data)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

CREATE VIEW lumen.trips_all AS
SELECT trip_id, rider_id, city, start_time, fare FROM lumen.trips
WHERE start_time >= today() - 90
UNION ALL
SELECT trip_id, rider_id, city, start_time, fare FROM lake.trips_history
WHERE start_time < today() - 90;

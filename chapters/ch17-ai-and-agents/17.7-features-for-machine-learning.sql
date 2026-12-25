-- Mastering ClickHouse, Chapter 17: Section 17.7
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT t.trip_id, t.start_time, f.trips_30d, f.avg_fare_30d, t.fare > 20 AS label
FROM lumen.trips AS t
ASOF LEFT JOIN lumen.rider_features_daily AS f
    ON t.rider_id = f.rider_id AND t.start_time >= f.as_of;

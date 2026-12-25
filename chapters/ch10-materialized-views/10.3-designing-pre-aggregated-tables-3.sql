-- Mastering ClickHouse, Chapter 10: Section 10.3 (Hide the -Merge functions from users)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

CREATE VIEW trips_hourly AS
SELECT city, vehicle_model, hour,
       sum(trips) AS trips, sum(revenue) AS revenue,
       uniqMerge(riders) AS unique_riders,
       avgMerge(avg_duration) AS avg_duration_s
FROM trips_hourly_agg
GROUP BY city, vehicle_model, hour;

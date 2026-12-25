-- Mastering ClickHouse, Chapter 13: Section 13.2 (Refreshable materialized views)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

CREATE MATERIALIZED VIEW lumen.mart_city_daily_mv
REFRESH DEPENDS ON lumen.stg_trips_mv
TO lumen.mart_city_daily AS
SELECT city, toDate(start_time) AS day, count() AS trips, sum(fare) AS revenue
FROM lumen.stg_trips
GROUP BY city, day;

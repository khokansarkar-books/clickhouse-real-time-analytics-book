-- Mastering ClickHouse, Chapter 10: Section 10.4 (Chaining refreshes: what changed in 26.6)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

CREATE MATERIALIZED VIEW rider_daily_mv
REFRESH EVERY 1 DAY OFFSET 1 HOUR
TO rider_daily AS
SELECT toDate(start_time) AS day, rider_id, count() AS trips, sum(fare) AS spend
FROM trips
WHERE start_time >= today() - 1 AND start_time < today()
GROUP BY day, rider_id;

CREATE MATERIALIZED VIEW rider_segments_mv
REFRESH DEPENDS ON rider_daily_mv
TO rider_segments AS
SELECT rider_id,
       multiIf(sum(trips) >= 20, 'power', sum(trips) >= 5, 'regular', 'occasional') AS segment
FROM rider_daily
WHERE day >= today() - 30
GROUP BY rider_id;

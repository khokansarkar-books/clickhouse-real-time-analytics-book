-- Mastering ClickHouse, Chapter 8: Section 8.4 (Fan-out: one stream, many tables)
-- Partly a fragment: some column lists are elided ( ... ).
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

-- Raw trips
CREATE MATERIALIZED VIEW mv_trips_raw TO trips AS SELECT ... FROM trip_events_queue;

-- Hourly revenue (SummingMergeTree, Chapter 5)
CREATE MATERIALIZED VIEW mv_city_hourly TO city_hourly_revenue AS
SELECT city, toStartOfHour(start_time) AS hour, count() AS trips,
       sum(fare) AS revenue, sum(duration_s) / 60 AS minutes
FROM trip_events_queue WHERE event = 'completed'
GROUP BY city, hour;

-- Daily rider statistics (AggregatingMergeTree, Chapter 5)
CREATE MATERIALIZED VIEW mv_city_daily TO city_daily_stats AS
SELECT city, toDate(start_time) AS day, uniqState(rider_id) AS riders, ...
FROM trip_events_queue WHERE event = 'completed'
GROUP BY city, day;

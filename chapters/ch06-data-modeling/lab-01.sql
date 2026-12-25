-- Mastering ClickHouse, Chapter 6: Hands-on lab: measure the effect of the ordering key
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

CREATE TABLE trips_by_id    AS trips ENGINE = MergeTree ORDER BY trip_id;
CREATE TABLE trips_by_time  AS trips ENGINE = MergeTree ORDER BY start_time;
CREATE TABLE trips_by_city  AS trips ENGINE = MergeTree
    ORDER BY (city, toStartOfDay(start_time), vehicle_model, start_time);

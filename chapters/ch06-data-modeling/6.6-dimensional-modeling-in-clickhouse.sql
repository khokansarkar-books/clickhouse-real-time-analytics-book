-- Mastering ClickHouse, Chapter 6: Section 6.6 (Slowly changing dimensions)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT t.trip_id, h.plan
FROM fact_trips AS t
ASOF LEFT JOIN dim_rider_history AS h
    ON t.rider_id = h.rider_id AND t.start_time >= h.valid_from;

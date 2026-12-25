-- Mastering ClickHouse, Chapter 6: Section 6.3 (When one sort order is not enough)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

ALTER TABLE trips ADD PROJECTION by_rider
(
    SELECT * ORDER BY rider_id, start_time
);
ALTER TABLE trips MATERIALIZE PROJECTION by_rider;

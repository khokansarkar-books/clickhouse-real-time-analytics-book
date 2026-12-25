-- Mastering ClickHouse, Chapter 10: Section 10.5 (Two kinds of projection)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

ALTER TABLE trips ADD PROJECTION by_rider
(
    SELECT * ORDER BY rider_id, start_time
);

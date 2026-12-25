-- Mastering ClickHouse, Chapter 10: Section 10.5 (Two kinds of projection)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

ALTER TABLE trips ADD PROJECTION daily_city_totals
(
    SELECT city, toDate(start_time), count(), sum(fare), uniq(rider_id)
    GROUP BY city, toDate(start_time)
);

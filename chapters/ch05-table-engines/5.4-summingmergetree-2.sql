-- Mastering ClickHouse, Chapter 5: Section 5.4
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

INSERT INTO city_hourly_revenue
SELECT city, toStartOfHour(start_time), count(), sum(fare), sum(duration_s) / 60
FROM trips_new_batch
GROUP BY city, toStartOfHour(start_time);

-- Mastering ClickHouse, Chapter 5: Hands-on lab: watch the engines work
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

INSERT INTO city_hourly_revenue
SELECT city, toStartOfHour(start_time), count(), sum(fare), sum(duration_s) / 60
FROM trips WHERE trip_id % 2 = 0
GROUP BY city, toStartOfHour(start_time);

INSERT INTO city_hourly_revenue
SELECT city, toStartOfHour(start_time), count(), sum(fare), sum(duration_s) / 60
FROM trips WHERE trip_id % 2 = 1
GROUP BY city, toStartOfHour(start_time);

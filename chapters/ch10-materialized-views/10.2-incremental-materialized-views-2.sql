-- Mastering ClickHouse, Chapter 10: Section 10.2 (Backfilling)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

INSERT INTO city_hourly_revenue
SELECT city, toStartOfHour(start_time) AS hour, count(), sum(fare)
FROM trips
WHERE start_time < '2026-12-01'      -- everything before the view was created
GROUP BY city, hour;

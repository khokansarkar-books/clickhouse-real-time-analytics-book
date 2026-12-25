-- Mastering ClickHouse, Chapter 5: Section 5.5 (An example: daily riders per city)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

INSERT INTO city_daily_stats
SELECT city, toDate(start_time) AS day,
       uniqState(rider_id),
       avgState(duration_s),
       quantileState(0.95)(fare),
       count()
FROM trips
GROUP BY city, day;

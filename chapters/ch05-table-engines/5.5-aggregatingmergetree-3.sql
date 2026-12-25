-- Mastering ClickHouse, Chapter 5: Section 5.5 (An example: daily riders per city)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

-- Daily
SELECT city, day, uniqMerge(riders) AS riders,
       round(avgMerge(avg_duration) / 60, 1) AS avg_minutes,
       quantileMerge(0.95)(p95_fare) AS p95_fare,
       sum(trips) AS trips
FROM city_daily_stats
GROUP BY city, day;

-- Weekly: states merge correctly across days
SELECT city, toStartOfWeek(day) AS week, uniqMerge(riders) AS weekly_riders
FROM city_daily_stats
GROUP BY city, week;

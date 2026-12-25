-- Mastering ClickHouse, Chapter 9: Section 9.5 (Detecting unusual values)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

WITH hourly AS
(
    SELECT toStartOfHour(start_time) AS hour, count() AS trips
    FROM trips WHERE city = 'Pune' GROUP BY hour
),
stats AS
(
    SELECT hour, trips,
           avg(trips)       OVER w AS mean_24h,
           stddevPop(trips) OVER w AS sd_24h
    FROM hourly
    WINDOW w AS (ORDER BY hour ROWS BETWEEN 24 PRECEDING AND 1 PRECEDING)
)
SELECT hour, trips, round(mean_24h) AS expected
FROM stats
WHERE sd_24h > 0 AND abs(trips - mean_24h) > 3 * sd_24h
ORDER BY hour;

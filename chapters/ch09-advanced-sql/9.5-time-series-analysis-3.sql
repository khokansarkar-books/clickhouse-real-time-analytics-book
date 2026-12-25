-- Mastering ClickHouse, Chapter 9: Section 9.5 (Rolling windows and change)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

WITH daily AS
(
    SELECT toDate(start_time) AS day, count() AS trips
    FROM trips GROUP BY day
)
SELECT
    day,
    trips,
    avg(trips) OVER (ORDER BY day ROWS BETWEEN 6 PRECEDING AND CURRENT ROW) AS avg_7d,
    trips - lagInFrame(trips, 7) OVER (ORDER BY day ROWS BETWEEN 7 PRECEDING AND CURRENT ROW) AS vs_last_week
FROM daily
ORDER BY day;

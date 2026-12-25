-- Mastering ClickHouse, Chapter 4: Section 4.6
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

WITH daily AS
(
    SELECT toDate(start_time) AS day, count() AS trips
    FROM trips
    GROUP BY day
)
SELECT
    day,
    trips,
    sum(trips) OVER (ORDER BY day)                                   AS running_total,
    avg(trips) OVER (ORDER BY day ROWS BETWEEN 6 PRECEDING AND CURRENT ROW) AS avg_7d
FROM daily
ORDER BY day;

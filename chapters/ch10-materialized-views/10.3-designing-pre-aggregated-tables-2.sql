-- Mastering ClickHouse, Chapter 10: Section 10.3 (Step 4. Query with -Merge)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT
    vehicle_model,
    sum(trips)                               AS trips,
    sum(revenue)                             AS revenue,
    uniqMerge(riders)                        AS unique_riders,
    round(avgMerge(avg_duration) / 60, 1)    AS avg_minutes,
    round(quantileMerge(0.95)(p95_duration) / 60, 1) AS p95_minutes
FROM trips_hourly_agg
WHERE city = 'Pune' AND hour >= now() - INTERVAL 7 DAY
GROUP BY vehicle_model
ORDER BY trips DESC;

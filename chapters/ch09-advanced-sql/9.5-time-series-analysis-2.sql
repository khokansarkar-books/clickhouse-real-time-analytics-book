-- Mastering ClickHouse, Chapter 9: Section 9.5 (Filling gaps)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT toStartOfInterval(start_time, INTERVAL 15 MINUTE) AS bucket, count() AS trips
FROM trips
WHERE city = 'Pune' AND start_time >= '2026-12-11' AND start_time < '2026-12-12'
GROUP BY bucket
ORDER BY bucket WITH FILL
    FROM toDateTime('2026-12-11 00:00:00')
    TO   toDateTime('2026-12-12 00:00:00')
    STEP INTERVAL 15 MINUTE;

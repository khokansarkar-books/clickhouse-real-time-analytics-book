-- Mastering ClickHouse, Chapter 4: Section 4.6
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT city, trip_id, duration_s
FROM
(
    SELECT city, trip_id, duration_s,
           row_number() OVER (PARTITION BY city ORDER BY duration_s DESC) AS rn
    FROM trips
    WHERE toDate(start_time) = '2026-12-01'
)
WHERE rn <= 3;

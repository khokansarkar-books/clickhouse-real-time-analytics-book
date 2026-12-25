-- Mastering ClickHouse, Chapter 9: Section 9.4
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT
    sum(r[1]) AS week0,
    sum(r[2]) AS week1,
    sum(r[3]) AS week2,
    sum(r[4]) AS week3
FROM
(
    SELECT rider_id,
           retention(
               toStartOfWeek(start_time) = '2026-11-02',
               toStartOfWeek(start_time) = '2026-11-09',
               toStartOfWeek(start_time) = '2026-11-16',
               toStartOfWeek(start_time) = '2026-11-23'
           ) AS r
    FROM trips
    GROUP BY rider_id
);

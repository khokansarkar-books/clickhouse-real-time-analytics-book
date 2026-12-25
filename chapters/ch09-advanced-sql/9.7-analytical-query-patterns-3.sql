-- Mastering ClickHouse, Chapter 9: Section 9.7 (Pivots)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT
    toDate(start_time) AS day,
    sumIf(fare, city = 'Pune')   AS pune,
    sumIf(fare, city = 'Berlin') AS berlin,
    sumIf(fare, city = 'Lisbon') AS lisbon
FROM trips
GROUP BY day
ORDER BY day;

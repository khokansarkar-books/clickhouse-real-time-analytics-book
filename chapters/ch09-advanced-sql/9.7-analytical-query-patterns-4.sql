-- Mastering ClickHouse, Chapter 9: Section 9.7 (Share of total)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT city, count() AS trips,
       round(trips / sum(trips) OVER () * 100, 1) AS share_pct
FROM trips
GROUP BY city
ORDER BY trips DESC;

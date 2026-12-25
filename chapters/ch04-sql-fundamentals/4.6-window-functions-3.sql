-- Mastering ClickHouse, Chapter 4: Section 4.6
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT day, trips,
       trips - lagInFrame(trips) OVER (ORDER BY day ROWS BETWEEN 1 PRECEDING AND CURRENT ROW) AS change
FROM daily;

-- Mastering ClickHouse, Chapter 9: Section 9.7 (Histograms)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT intDiv(duration_s, 300) * 5 AS minutes_from, count() AS trips
FROM trips
GROUP BY minutes_from
ORDER BY minutes_from;

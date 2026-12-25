-- Mastering ClickHouse, Chapter 4: Section 4.9 (Conditional logic)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT multiIf(duration_s < 300, 'short', duration_s < 1200, 'medium', 'long') AS trip_length,
       count()
FROM trips
GROUP BY trip_length;

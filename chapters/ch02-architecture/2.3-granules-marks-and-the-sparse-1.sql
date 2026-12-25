-- Mastering ClickHouse, Chapter 2: Section 2.3 (How a query uses the index)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT count(), avg(duration_s)
FROM trips
WHERE city = 'Pune'
  AND start_time >= '2026-12-01' AND start_time < '2026-12-02';

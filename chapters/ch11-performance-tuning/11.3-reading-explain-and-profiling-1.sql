-- Mastering ClickHouse, Chapter 11: Section 11.3 (Step 1: How much data does it read?)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

EXPLAIN indexes = 1
SELECT vehicle_model, count(), sum(fare)
FROM trips
WHERE city = 'Pune' AND start_time >= '2026-12-01' AND start_time < '2026-12-08'
GROUP BY vehicle_model;

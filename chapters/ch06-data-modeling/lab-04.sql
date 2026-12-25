-- Mastering ClickHouse, Chapter 6: Hands-on lab: measure the effect of the ordering key
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT vehicle_model, count(), sum(fare)
FROM trips_by_city
WHERE city = 'Pune' AND start_time >= '2026-12-01' AND start_time < '2026-12-08'
GROUP BY vehicle_model;

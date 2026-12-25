-- Mastering ClickHouse, Chapter 9: Section 9.7 (Latest value per key: argMax)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT vehicle_id, argMax(battery_pct, ts) AS battery, max(ts) AS as_of
FROM vehicle_telemetry
GROUP BY vehicle_id;

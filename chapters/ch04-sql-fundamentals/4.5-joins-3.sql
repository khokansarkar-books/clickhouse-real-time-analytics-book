-- Mastering ClickHouse, Chapter 4: Section 4.5 (ClickHouse join extensions)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

-- For each trip, the vehicle's battery level from the most recent reading before it started
SELECT t.trip_id, t.start_time, v.battery_pct
FROM trips AS t
ASOF LEFT JOIN vehicle_telemetry AS v
    ON t.vehicle_id = v.vehicle_id AND t.start_time >= v.ts;

-- Mastering ClickHouse, Chapter 5: Section 5.2 (Watching and controlling merges)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

-- Merges running right now
SELECT table, elapsed, progress, num_parts, result_part_name
FROM system.merges;

-- Number of active parts per partition
SELECT partition, count() AS parts
FROM system.parts
WHERE table = 'vehicle_telemetry' AND active
GROUP BY partition
ORDER BY partition;

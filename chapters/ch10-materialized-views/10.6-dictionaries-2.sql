-- Mastering ClickHouse, Chapter 10: Section 10.6 (Using a dictionary)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT
    dictGet('vehicles_dict', 'model', vehicle_id) AS model,
    count() AS trips,
    avg(duration_s) AS avg_s
FROM trips
WHERE start_time >= today() - 7
GROUP BY model;

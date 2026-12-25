-- Mastering ClickHouse, Chapter 4: Section 4.4 (Aggregate combinators)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT
    city,
    count()                                   AS all_trips,
    countIf(duration_s > 1800)                AS long_trips,
    sumIf(fare, toDayOfWeek(start_time) >= 6) AS weekend_revenue,
    uniqIf(vehicle_id, toHour(start_time) < 6) AS night_vehicles
FROM trips
GROUP BY city;

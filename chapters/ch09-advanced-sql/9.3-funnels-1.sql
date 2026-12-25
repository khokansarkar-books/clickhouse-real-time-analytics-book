-- Mastering ClickHouse, Chapter 9: Section 9.3
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT
    level,
    count() AS riders
FROM
(
    SELECT
        rider_id,
        windowFunnel(1800)(               -- 30-minute window, in seconds
            event_time,
            event_type = 'app_open',
            event_type = 'vehicle_scanned',
            event_type = 'ride_started',
            event_type = 'ride_completed'
        ) AS level
    FROM app_events
    WHERE event_time >= '2026-12-01' AND event_time < '2026-12-08'
    GROUP BY rider_id
)
GROUP BY level
ORDER BY level;

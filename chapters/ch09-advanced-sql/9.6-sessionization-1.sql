-- Mastering ClickHouse, Chapter 9: Section 9.6 (The window-function method)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

WITH
    marked AS
    (
        SELECT
            rider_id,
            event_time,
            event_type,
            dateDiff('second',
                     lagInFrame(event_time) OVER w,
                     event_time) AS gap_s,
            row_number() OVER w = 1 OR gap_s > 1800 AS is_start
        FROM app_events
        WHERE event_time >= '2026-12-11' AND event_time < '2026-12-12'
        WINDOW w AS (PARTITION BY rider_id ORDER BY event_time
                     ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW)
    ),
    sessioned AS
    (
        SELECT *,
               sum(is_start) OVER (PARTITION BY rider_id ORDER BY event_time
                                   ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS session_no
        FROM marked
    )
SELECT
    rider_id,
    session_no,
    min(event_time)                          AS session_start,
    dateDiff('second', min(event_time), max(event_time)) AS duration_s,
    count()                                  AS events,
    countIf(event_type = 'ride_started') > 0 AS started_ride
FROM sessioned
GROUP BY rider_id, session_no;

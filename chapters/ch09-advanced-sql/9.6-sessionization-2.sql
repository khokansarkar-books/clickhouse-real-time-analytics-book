-- Mastering ClickHouse, Chapter 9: Section 9.6 (The array method)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT
    rider_id,
    arraySort(groupArray(event_time)) AS times,
    arrayMap((t, i) -> i = 1 OR dateDiff('second', times[i - 1], t) > 1800,
             times, arrayEnumerate(times)) AS starts,
    arraySum(starts) AS sessions
FROM app_events
WHERE event_time >= '2026-12-11' AND event_time < '2026-12-12'
GROUP BY rider_id;

-- Mastering ClickHouse, Chapter 9: Section 9.4
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

WITH first_week AS
(
    SELECT rider_id, min(toStartOfWeek(start_time)) AS cohort
    FROM trips GROUP BY rider_id
)
SELECT
    f.cohort,
    dateDiff('week', f.cohort, toStartOfWeek(t.start_time)) AS week_offset,
    uniq(t.rider_id) AS active_riders
FROM trips AS t
INNER JOIN first_week AS f USING (rider_id)
GROUP BY f.cohort, week_offset
ORDER BY f.cohort, week_offset;

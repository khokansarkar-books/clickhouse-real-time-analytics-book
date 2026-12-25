-- Mastering ClickHouse, Chapter 16: Section 16.7
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT t.city,
       quantile(0.95)(s.Duration) / 1e6 AS p95_unlock_ms,
       count()                          AS unlocks,
       sum(t.fare)                      AS revenue
FROM otel_traces AS s
INNER JOIN lumen.trips AS t ON t.trip_id = toUInt64(s.SpanAttributes['trip_id'])
WHERE s.SpanName = 'unlock_vehicle'
  AND s.Timestamp >= yesterday() AND s.Timestamp < today()
GROUP BY t.city
ORDER BY p95_unlock_ms DESC;

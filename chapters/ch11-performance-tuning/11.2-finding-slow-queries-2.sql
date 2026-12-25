-- Mastering ClickHouse, Chapter 11: Section 11.2
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT event_time, exception_code, exception, query
FROM system.query_log
WHERE type IN ('ExceptionBeforeStart', 'ExceptionWhileProcessing')
  AND event_time >= now() - INTERVAL 1 DAY
ORDER BY event_time DESC
LIMIT 20;

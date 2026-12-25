-- Mastering ClickHouse, Chapter 16: Section 16.2
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT errorCodeToName(exception_code) AS error, count() AS n, any(query) AS example
FROM system.query_log
WHERE type IN ('ExceptionBeforeStart', 'ExceptionWhileProcessing')
  AND event_time > now() - INTERVAL 1 HOUR
GROUP BY error ORDER BY n DESC;

-- Mastering ClickHouse, Chapter 15: Section 15.6
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT event_time, user, client_hostname, query_kind, query
FROM system.query_log
WHERE type = 'QueryFinish'
  AND has(tables, 'lumen.riders')
  AND event_date >= today() - 7
ORDER BY event_time DESC;

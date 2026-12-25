-- Mastering ClickHouse, Chapter 2: Section 2.5 (The query log)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT query_duration_ms, read_rows, formatReadableSize(read_bytes) AS read,
       formatReadableSize(memory_usage) AS memory, query
FROM system.query_log
WHERE type = 'QueryFinish'
ORDER BY event_time DESC
LIMIT 10;

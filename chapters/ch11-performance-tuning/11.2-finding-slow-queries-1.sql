-- Mastering ClickHouse, Chapter 11: Section 11.2
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT
    normalized_query_hash,
    any(query)                              AS example,
    count()                                 AS runs,
    round(avg(query_duration_ms))           AS avg_ms,
    round(quantile(0.95)(query_duration_ms)) AS p95_ms,
    formatReadableSize(sum(read_bytes))     AS total_read,
    formatReadableSize(max(memory_usage))   AS max_memory
FROM system.query_log
WHERE type = 'QueryFinish'
  AND event_time >= now() - INTERVAL 1 DAY
  AND query_kind = 'Select'
GROUP BY normalized_query_hash
ORDER BY sum(query_duration_ms) DESC
LIMIT 20;

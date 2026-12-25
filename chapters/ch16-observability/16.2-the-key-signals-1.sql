-- Mastering ClickHouse, Chapter 16: Section 16.2
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT normalized_query_hash,
       any(query)                                AS example,
       count()                                   AS runs,
       quantile(0.95)(query_duration_ms)         AS p95_ms,
       formatReadableSize(sum(read_bytes))       AS read
FROM system.query_log
WHERE type = 'QueryFinish' AND event_time > now() - INTERVAL 1 HOUR
GROUP BY normalized_query_hash
ORDER BY p95_ms DESC
LIMIT 10;

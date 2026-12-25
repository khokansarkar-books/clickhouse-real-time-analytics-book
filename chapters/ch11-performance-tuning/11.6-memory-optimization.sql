-- Mastering ClickHouse, Chapter 11: Section 11.6 (Finding memory-hungry queries)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT normalized_query_hash, any(query) AS example,
       formatReadableSize(max(memory_usage)) AS peak_memory, count() AS runs
FROM system.query_log
WHERE type = 'QueryFinish' AND event_time >= now() - INTERVAL 1 DAY
GROUP BY normalized_query_hash
ORDER BY max(memory_usage) DESC
LIMIT 10;

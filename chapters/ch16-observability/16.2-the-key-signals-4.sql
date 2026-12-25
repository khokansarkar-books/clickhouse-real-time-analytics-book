-- Mastering ClickHouse, Chapter 16: Section 16.2
-- Contains a placeholder: replace '...' with a query_id.
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT query_id, user, elapsed, formatReadableSize(memory_usage) AS mem, query
FROM system.processes ORDER BY elapsed DESC;

KILL QUERY WHERE query_id = '...';

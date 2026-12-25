-- Mastering ClickHouse, Chapter 16: Lab: Observe ClickHouse, then observe Lumen Rides with ClickStack (Part B: ClickStack)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SHOW CREATE TABLE otel_traces;

SELECT ServiceName, count() AS spans, quantile(0.95)(Duration) / 1e6 AS p95_ms
FROM otel_traces
GROUP BY ServiceName
ORDER BY p95_ms DESC;

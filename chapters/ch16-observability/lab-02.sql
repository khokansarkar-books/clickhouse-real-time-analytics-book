-- Mastering ClickHouse, Chapter 16: Lab: Observe ClickHouse, then observe Lumen Rides with ClickStack (Part A: Diagnose ClickHouse with system tables)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT user, count() AS inserts, sum(written_rows) AS rows, avg(written_rows) AS rows_per_insert
FROM system.query_log
WHERE query_kind = 'Insert' AND type = 'QueryFinish' AND event_time > now() - INTERVAL 10 MINUTE
GROUP BY user;

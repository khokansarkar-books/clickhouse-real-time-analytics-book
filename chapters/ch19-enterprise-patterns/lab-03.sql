-- Mastering ClickHouse, Chapter 19: Lab: Multi-tenant partner analytics
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT event, count() FROM lumen.partner_events WHERE tenant_id = 17 GROUP BY event;
SELECT event, count() FROM lumen.partner_events WHERE tenant_id = 1 GROUP BY event;

SYSTEM FLUSH LOGS;
SELECT query, read_rows, query_duration_ms FROM system.query_log
WHERE type = 'QueryFinish' AND query LIKE '%partner_events WHERE tenant_id%'
ORDER BY event_time DESC LIMIT 2;

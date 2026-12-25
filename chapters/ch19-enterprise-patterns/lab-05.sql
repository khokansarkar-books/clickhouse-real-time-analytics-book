-- Mastering ClickHouse, Chapter 19: Lab: Multi-tenant partner analytics
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT event, count() * 10 AS approx FROM lumen.partner_events SAMPLE 0.1
WHERE tenant_id = 1 GROUP BY event;

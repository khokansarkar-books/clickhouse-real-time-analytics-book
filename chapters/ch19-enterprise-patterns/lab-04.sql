-- Mastering ClickHouse, Chapter 19: Lab: Multi-tenant partner analytics
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

CREATE TABLE lumen.partner_hourly
(tenant_id UInt32, hour DateTime, event LowCardinality(String), events UInt64)
ENGINE = SummingMergeTree ORDER BY (tenant_id, hour, event);

CREATE MATERIALIZED VIEW lumen.partner_hourly_mv TO lumen.partner_hourly AS
SELECT tenant_id, toStartOfHour(ts) AS hour, event, count() AS events
FROM lumen.partner_events GROUP BY tenant_id, hour, event;

INSERT INTO lumen.partner_hourly
SELECT tenant_id, toStartOfHour(ts), event, count() FROM lumen.partner_events GROUP BY ALL;

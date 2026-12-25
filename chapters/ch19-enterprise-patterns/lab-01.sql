-- Mastering ClickHouse, Chapter 19: Lab: Multi-tenant partner analytics
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

CREATE TABLE lumen.partner_events
(
    tenant_id  UInt32,
    ts         DateTime,
    vehicle_id UInt32,
    event      LowCardinality(String),
    request_id UInt64
)
ENGINE = MergeTree
PARTITION BY toYYYYMM(ts)
ORDER BY (tenant_id, toStartOfHour(ts), cityHash64(request_id))
SAMPLE BY cityHash64(request_id);

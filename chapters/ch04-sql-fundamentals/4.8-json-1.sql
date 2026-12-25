-- Mastering ClickHouse, Chapter 4: Section 4.8
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

CREATE TABLE app_events
(
    event_time DateTime64(3),
    event_type LowCardinality(String),
    payload    JSON
)
ENGINE = MergeTree
ORDER BY (event_type, event_time);

INSERT INTO app_events VALUES
(now64(3), 'unlock', '{"rider": {"id": 81734, "plan": "monthly"}, "vehicle": "SC-20931", "battery": 87}'),
(now64(3), 'payment', '{"rider": {"id": 81734}, "amount": 4.5, "currency": "EUR"}');

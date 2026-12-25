-- Mastering ClickHouse, Chapter 8: Section 8.4 (Handling bad messages)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

CREATE MATERIALIZED VIEW trip_events_errors_mv TO kafka_errors AS
SELECT now() AS seen_at, _topic AS topic, _partition AS partition,
       _offset AS offset, _raw_message AS raw, _error AS error
FROM trip_events_queue
WHERE length(_error) > 0;

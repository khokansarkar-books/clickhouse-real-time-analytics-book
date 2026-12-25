-- Mastering ClickHouse, Chapter 13: Section 13.5 (Idempotent inserts)
-- Fragment: the rows after FORMAT JSONEachRow are elided.
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

INSERT INTO lumen.raw_trip_events
SETTINGS insert_deduplication_token = 'kafka-trips-p3-offset-918200'
FORMAT JSONEachRow ...

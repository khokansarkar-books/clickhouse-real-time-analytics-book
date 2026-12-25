-- Mastering ClickHouse, Chapter 6: Section 6.7
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

ALTER TABLE vehicle_telemetry MODIFY TTL
    toDateTime(ts) + INTERVAL 7 DAY  TO VOLUME 'warm',
    toDateTime(ts) + INTERVAL 90 DAY DELETE;

-- Mastering ClickHouse, Chapter 7: Section 7.3 (Enabled by default in recent releases)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

ALTER USER telemetry_writer SETTINGS async_insert = 1, wait_for_async_insert = 1;

INSERT INTO vehicle_telemetry SETTINGS async_insert = 1, wait_for_async_insert = 1
VALUES ('SC-20931', now64(3), 18.5204, 73.8567, 71, 14.2);

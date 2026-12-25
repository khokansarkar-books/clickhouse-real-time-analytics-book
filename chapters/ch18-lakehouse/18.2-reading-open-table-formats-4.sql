-- Mastering ClickHouse, Chapter 18: Section 18.2 (Time travel)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT count() FROM lake.trips_history
SETTINGS iceberg_timestamp_ms = 1765497600000;   -- as of 2025-12-12 00:00 UTC

SELECT count() FROM lake.trips_history
SETTINGS iceberg_snapshot_id = 3821550127947089009;

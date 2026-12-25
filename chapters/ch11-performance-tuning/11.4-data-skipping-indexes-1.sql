-- Mastering ClickHouse, Chapter 11: Section 11.4
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

ALTER TABLE trips ADD INDEX idx_rider rider_id TYPE bloom_filter(0.01) GRANULARITY 4;
ALTER TABLE trips MATERIALIZE INDEX idx_rider;

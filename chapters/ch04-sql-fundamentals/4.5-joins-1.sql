-- Mastering ClickHouse, Chapter 4: Section 4.5
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

ALTER TABLE trips ADD COLUMN rider_id UInt32 DEFAULT trip_id % 2000000;

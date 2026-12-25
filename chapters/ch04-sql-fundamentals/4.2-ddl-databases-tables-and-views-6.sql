-- Mastering ClickHouse, Chapter 4: Section 4.2 (Changing tables with ALTER)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

ALTER TABLE trips DROP PARTITION 202610;
ALTER TABLE trips DETACH PARTITION 202611;
ALTER TABLE trips ATTACH PARTITION 202611;

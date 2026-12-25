-- Mastering ClickHouse, Chapter 4: Section 4.3 (UPDATE)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

UPDATE riders SET plan = 'annual', updated_at = now() WHERE rider_id = 1;

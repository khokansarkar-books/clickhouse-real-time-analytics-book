-- Mastering ClickHouse, Chapter 4: Section 4.2 (Changing tables with ALTER)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

ALTER TABLE trips ADD COLUMN payment_method LowCardinality(String) DEFAULT 'card';
ALTER TABLE trips MODIFY COLUMN fare Decimal(12, 2);
ALTER TABLE trips RENAME COLUMN payment_method TO pay_method;
ALTER TABLE trips DROP COLUMN pay_method;
ALTER TABLE trips MODIFY TTL start_time + INTERVAL 3 YEAR;

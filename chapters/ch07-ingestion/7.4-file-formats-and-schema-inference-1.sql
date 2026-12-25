-- Mastering ClickHouse, Chapter 7: Section 7.4 (Schema inference)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

DESCRIBE file('payments_2026_12_11.parquet');

SELECT * FROM file('payments_2026_12_11.csv') LIMIT 5;

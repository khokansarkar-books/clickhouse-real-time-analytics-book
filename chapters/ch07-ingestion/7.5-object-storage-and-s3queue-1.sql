-- Mastering ClickHouse, Chapter 7: Section 7.5 (One-off loads with s3())
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

INSERT INTO payments
SELECT *
FROM s3('https://lumen-partner-drop.s3.eu-west-1.amazonaws.com/payments/2026/12/*.parquet',
        '<access_key_id>', '<secret_access_key>');

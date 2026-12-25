-- Mastering ClickHouse, Chapter 7: Section 7.4 (Schema inference)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

INSERT INTO payments
SELECT payment_id, rider_id, toDecimal64(amount, 2), currency, paid_at
FROM file('payments_2026_12_11.csv');

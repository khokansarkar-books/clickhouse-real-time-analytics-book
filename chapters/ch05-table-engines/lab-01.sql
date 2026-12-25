-- Mastering ClickHouse, Chapter 5: Hands-on lab: watch the engines work
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT count() FROM vehicles;          -- 3 rows before merging
SELECT count() FROM vehicles FINAL;    -- 1 row with FINAL
OPTIMIZE TABLE vehicles FINAL;
SELECT count() FROM vehicles;          -- 1 row after the merge

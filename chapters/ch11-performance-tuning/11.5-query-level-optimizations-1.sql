-- Mastering ClickHouse, Chapter 11: Section 11.5 (Filter on the sorting key, in a form the index understands)
-- Fragments: WHERE clauses.
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

WHERE city = 'Pune'
WHERE start_time >= '2026-12-01' AND start_time < '2026-12-08'
WHERE toDate(start_time) = '2026-12-07'        -- monotonic function of a key column

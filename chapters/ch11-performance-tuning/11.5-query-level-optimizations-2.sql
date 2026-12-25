-- Mastering ClickHouse, Chapter 11: Section 11.5 (Filter on the sorting key, in a form the index understands)
-- Fragments: WHERE clauses.
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

WHERE lower(city) = 'pune'                     -- function the index cannot invert
WHERE city LIKE '%une'                         -- leading wildcard
WHERE start_time + INTERVAL 1 HOUR > now()     -- arithmetic on the column side

-- Mastering ClickHouse, Chapter 2: Section 2.5 (Seeing the stages)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

-- The syntax tree
EXPLAIN AST SELECT city, count() FROM trips GROUP BY city;

-- The logical plan, with index use
EXPLAIN PLAN indexes = 1
SELECT city, count() FROM trips WHERE city = 'Pune' GROUP BY city;

-- The physical pipeline, with the number of parallel streams
EXPLAIN PIPELINE
SELECT city, count() FROM trips GROUP BY city;

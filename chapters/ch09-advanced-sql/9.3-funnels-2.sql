-- Mastering ClickHouse, Chapter 9: Section 9.3
-- Fragment: the inner query is elided; it is the query in 9.3-funnels-1.sql.
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT
    countIf(level >= 1) AS opened,
    countIf(level >= 2) AS scanned,
    countIf(level >= 3) AS started,
    countIf(level >= 4) AS completed,
    round(completed / opened * 100, 1) AS conversion_pct
FROM ( /* the inner query above */ );

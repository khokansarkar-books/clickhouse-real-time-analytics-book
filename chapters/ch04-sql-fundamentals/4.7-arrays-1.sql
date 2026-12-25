-- Mastering ClickHouse, Chapter 4: Section 4.7
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT
    [3, 1, 2]                       AS a,
    length(a)                       AS len,
    arraySort(a)                    AS sorted,
    has(a, 2)                       AS contains_two,
    arrayMap(x -> x * 10, a)        AS times_ten,
    arrayFilter(x -> x > 1, a)      AS above_one,
    arraySum(a)                     AS total;

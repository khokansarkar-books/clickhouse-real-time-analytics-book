-- Mastering ClickHouse, Chapter 9: Section 9.1 (Practical rules for large joins)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT t.city, sum(p.amount) AS collected
FROM trips AS t
INNER JOIN payments AS p ON t.trip_id = p.trip_id
GROUP BY t.city
SETTINGS join_algorithm = 'full_sorting_merge';

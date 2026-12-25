-- Mastering ClickHouse, Chapter 4: Section 4.5 (Standard joins)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT r.home_city, count() AS trips, sum(t.fare) AS revenue
FROM trips AS t
INNER JOIN riders AS r ON t.rider_id = r.rider_id
GROUP BY r.home_city;

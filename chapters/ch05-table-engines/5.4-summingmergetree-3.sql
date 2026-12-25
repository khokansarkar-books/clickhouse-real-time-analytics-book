-- Mastering ClickHouse, Chapter 5: Section 5.4 (Querying a summing table)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT city, hour, sum(trips) AS trips, sum(revenue) AS revenue
FROM city_hourly_revenue
WHERE hour >= today() - 7
GROUP BY city, hour
ORDER BY city, hour;

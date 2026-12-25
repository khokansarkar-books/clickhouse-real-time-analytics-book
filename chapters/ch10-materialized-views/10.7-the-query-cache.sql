-- Mastering ClickHouse, Chapter 10: Section 10.7
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT city, sum(trips) FROM trips_hourly_agg
WHERE hour >= now() - INTERVAL 1 DAY
GROUP BY city
SETTINGS use_query_cache = 1, query_cache_ttl = 30, query_cache_nondeterministic_function_handling = 'save';

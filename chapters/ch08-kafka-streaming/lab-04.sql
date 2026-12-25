-- Mastering ClickHouse, Chapter 8: Hands-on lab: a Kafka pipeline for Lumen Rides
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT count(), max(start_time) FROM trips WHERE trip_id >= 10000000;
SELECT city, sum(trips), sum(revenue) FROM city_hourly_revenue GROUP BY city;

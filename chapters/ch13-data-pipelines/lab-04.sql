-- Mastering ClickHouse, Chapter 13: Lab: A daily pipeline for Lumen Rides
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT view, status, last_success_time, next_refresh_time
FROM system.view_refreshes WHERE database = 'lumen';

SELECT * FROM lumen.mart_city_daily ORDER BY day, city LIMIT 8;

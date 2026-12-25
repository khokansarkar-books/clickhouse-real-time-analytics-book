-- Mastering ClickHouse, Chapter 4: Section 4.2 (Views)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

CREATE VIEW daily_city_trips AS
SELECT toDate(start_time) AS day, city, count() AS trips
FROM trips
GROUP BY day, city;

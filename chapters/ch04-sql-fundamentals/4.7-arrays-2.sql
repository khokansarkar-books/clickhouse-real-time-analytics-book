-- Mastering ClickHouse, Chapter 4: Section 4.7 (Building and expanding arrays)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

-- Each rider's cities, as an array
SELECT rider_id, groupUniqArray(city) AS cities
FROM trips
GROUP BY rider_id
LIMIT 5;

-- Expand tag arrays into one row per tag
SELECT trip_id, tag
FROM trips_with_tags
ARRAY JOIN tags AS tag;

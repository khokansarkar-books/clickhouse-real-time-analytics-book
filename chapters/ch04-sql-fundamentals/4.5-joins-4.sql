-- Mastering ClickHouse, Chapter 4: Section 4.5 (Dictionaries: often better than a join)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT dictGet('city_dict', 'country', city) AS country, count()
FROM trips
GROUP BY country;

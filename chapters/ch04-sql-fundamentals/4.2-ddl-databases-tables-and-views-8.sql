-- Mastering ClickHouse, Chapter 4: Section 4.2 (Views)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

CREATE VIEW city_trips AS
SELECT * FROM trips WHERE city = {city:String};

SELECT count() FROM city_trips(city = 'Pune');

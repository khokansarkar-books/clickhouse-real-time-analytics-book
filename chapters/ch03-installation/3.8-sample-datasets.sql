-- Mastering ClickHouse, Chapter 3: Section 3.8 (The Lumen Rides data generator)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT *
FROM generateRandom('rider_id UInt32, signup_date Date, home_city LowCardinality(String)', 42)
LIMIT 1000;

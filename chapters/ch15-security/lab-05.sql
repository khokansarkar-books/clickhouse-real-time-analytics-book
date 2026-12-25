-- Mastering ClickHouse, Chapter 15: Lab: Secure the Lumen Rides warehouse
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT city, count() FROM lumen.trips GROUP BY city;      -- all four cities
SELECT home_city, count() FROM lumen.riders GROUP BY home_city;  -- works
SELECT email FROM lumen.riders LIMIT 1;                   -- fails: no access to email
SELECT * FROM lumen.riders LIMIT 1;                       -- also fails
SELECT * FROM system.quota_usage;                         -- your usage so far

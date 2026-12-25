-- Mastering ClickHouse, Chapter 15: Lab: Secure the Lumen Rides warehouse
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

CREATE ROLE analyst;
GRANT SELECT ON lumen.trips TO analyst;
GRANT SELECT(rider_id, home_city, plan) ON lumen.riders TO analyst;

CREATE ROLE city_ops;
GRANT SELECT ON lumen.trips TO city_ops;

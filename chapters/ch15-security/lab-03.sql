-- Mastering ClickHouse, Chapter 15: Lab: Secure the Lumen Rides warehouse
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

CREATE ROW POLICY own_city ON lumen.trips FOR SELECT
    USING has(splitByChar(',', getSetting('SQL_cities')), city)
    TO city_ops;

CREATE ROW POLICY everyone_else ON lumen.trips FOR SELECT USING 1 TO ALL EXCEPT city_ops;

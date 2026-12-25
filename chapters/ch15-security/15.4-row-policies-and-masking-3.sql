-- Mastering ClickHouse, Chapter 15: Section 15.4 (Row policies)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

CREATE ROW POLICY own_city ON lumen.trips FOR SELECT
    USING has(splitByChar(',', getSetting('SQL_cities')), city) TO city_ops;

ALTER USER lea SETTINGS SQL_cities = 'Paris' CONST;

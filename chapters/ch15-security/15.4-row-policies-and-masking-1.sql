-- Mastering ClickHouse, Chapter 15: Section 15.4 (Row policies)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

CREATE ROW POLICY paris_only ON lumen.trips
    FOR SELECT USING city = 'Paris' TO city_ops_paris;

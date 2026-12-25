-- Mastering ClickHouse, Chapter 15: Section 15.4 (Row policies)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

CREATE ROW POLICY everyone_else ON lumen.trips
    FOR SELECT USING 1 TO ALL EXCEPT city_ops_paris;

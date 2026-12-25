-- Mastering ClickHouse, Chapter 15: Section 15.3
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

CREATE ROLE analyst;
GRANT SELECT ON lumen.trips TO analyst;
GRANT SELECT ON lumen.mart_city_daily TO analyst;

GRANT analyst TO maria;

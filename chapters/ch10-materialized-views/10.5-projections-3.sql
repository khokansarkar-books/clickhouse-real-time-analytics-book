-- Mastering ClickHouse, Chapter 10: Section 10.5 (Building projections for existing data)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

ALTER TABLE trips MATERIALIZE PROJECTION daily_city_totals;

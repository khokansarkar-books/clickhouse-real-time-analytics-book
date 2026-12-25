-- Mastering ClickHouse, Chapter 15: Section 15.3 (Column-level grants)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

GRANT SELECT(rider_id, home_city, signup_date, plan) ON lumen.riders TO analyst;

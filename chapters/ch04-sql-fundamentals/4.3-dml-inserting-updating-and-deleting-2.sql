-- Mastering ClickHouse, Chapter 4: Section 4.3 (INSERT)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

INSERT INTO riders FORMAT JSONEachRow
{"rider_id": 3, "name": "Maria Costa", "home_city": "Lisbon", "plan": "annual", "signup_date": "2026-07-20"}

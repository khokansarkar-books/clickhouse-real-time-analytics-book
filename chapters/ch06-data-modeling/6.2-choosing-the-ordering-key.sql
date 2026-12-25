-- Mastering ClickHouse, Chapter 6: Section 6.2 (A four-step method)
-- Fragment: an ORDER BY clause.
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

ORDER BY (city, toStartOfDay(start_time), vehicle_model, start_time)

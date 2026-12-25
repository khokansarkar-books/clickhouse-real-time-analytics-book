-- Mastering ClickHouse, Chapter 6: Section 6.3 (A shorter primary key)
-- Fragment: key clauses of a CREATE TABLE.
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

ORDER BY (city, toStartOfDay(start_time), vehicle_model, start_time)
PRIMARY KEY (city, toStartOfDay(start_time))

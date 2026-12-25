-- Mastering ClickHouse, Chapter 4: Section 4.3 (Mutations)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

ALTER TABLE trips UPDATE fare = fare * 1.05 WHERE city = 'Lisbon';
ALTER TABLE trips DELETE WHERE start_time < '2026-01-01';

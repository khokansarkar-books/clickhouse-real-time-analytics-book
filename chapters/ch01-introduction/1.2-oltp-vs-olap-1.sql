-- Mastering ClickHouse, Chapter 1: Section 1.2
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

UPDATE vehicles
SET status = 'in_use', rider_id = 81734
WHERE vehicle_id = 'SC-20931';

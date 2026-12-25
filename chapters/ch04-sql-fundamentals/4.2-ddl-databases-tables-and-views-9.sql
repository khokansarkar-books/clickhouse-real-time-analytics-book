-- Mastering ClickHouse, Chapter 4: Section 4.2 (Dropping and truncating)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

TRUNCATE TABLE trips_backup;   -- remove all rows, keep the table
DROP TABLE trips_backup;       -- remove the table

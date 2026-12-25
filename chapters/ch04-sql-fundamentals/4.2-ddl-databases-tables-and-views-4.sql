-- Mastering ClickHouse, Chapter 4: Section 4.2 (Tables)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

CREATE TABLE trips_backup AS trips;

CREATE TABLE pune_trips
ENGINE = MergeTree ORDER BY start_time
AS SELECT * FROM trips WHERE city = 'Pune';

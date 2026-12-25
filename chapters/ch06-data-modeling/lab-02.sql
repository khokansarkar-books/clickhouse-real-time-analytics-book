-- Mastering ClickHouse, Chapter 6: Hands-on lab: measure the effect of the ordering key
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

INSERT INTO trips_by_id   SELECT * FROM trips;
INSERT INTO trips_by_time SELECT * FROM trips;
INSERT INTO trips_by_city SELECT * FROM trips;
OPTIMIZE TABLE trips_by_id FINAL;
OPTIMIZE TABLE trips_by_time FINAL;
OPTIMIZE TABLE trips_by_city FINAL;

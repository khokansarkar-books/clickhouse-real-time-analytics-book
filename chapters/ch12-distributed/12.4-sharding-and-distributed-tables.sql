-- Mastering ClickHouse, Chapter 12: Section 12.4
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

CREATE TABLE trips ON CLUSTER lumen_cluster AS trips_local
ENGINE = Distributed(lumen_cluster, lumen, trips_local, cityHash64(rider_id));

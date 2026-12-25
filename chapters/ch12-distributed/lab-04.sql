-- Mastering ClickHouse, Chapter 12: Lab: Build a 2-shard, 2-replica cluster for Lumen Rides
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT hostName() AS host, count() FROM clusterAllReplicas(lumen_cluster, lumen.trips_local) GROUP BY host ORDER BY host;

-- Mastering ClickHouse, Chapter 12: Lab: Build a 2-shard, 2-replica cluster for Lumen Rides
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT cluster, shard_num, replica_num, host_name FROM system.clusters WHERE cluster = 'lumen_cluster';
SELECT * FROM system.zookeeper WHERE path = '/';

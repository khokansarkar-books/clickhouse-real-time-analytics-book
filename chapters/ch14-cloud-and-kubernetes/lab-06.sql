-- Mastering ClickHouse, Chapter 14: Lab: ClickHouse on Kubernetes with the official operator
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT cluster, shard_num, replica_num, host_name FROM system.clusters;
SELECT * FROM system.macros;

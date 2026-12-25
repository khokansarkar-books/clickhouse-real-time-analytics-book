-- Mastering ClickHouse, Chapter 12: Section 12.2 (Checking replication health)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT database, table, is_readonly, absolute_delay, queue_size,
       inserts_in_queue, merges_in_queue, active_replicas, total_replicas
FROM system.replicas
WHERE table = 'trips_local';

-- Mastering ClickHouse, Chapter 12: Section 12.7 (Parallel replicas: using replicas for speed)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SET enable_parallel_replicas = 1,
    max_parallel_replicas = 3,
    cluster_for_parallel_replicas = 'lumen_cluster';

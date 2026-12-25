-- Mastering ClickHouse, Chapter 5: Section 5.7
-- Fragment: the column list is elided ( ... ).
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

CREATE TABLE trips ON CLUSTER lumen_cluster
( ... )
ENGINE = ReplicatedMergeTree('/clickhouse/tables/{shard}/lumen/trips', '{replica}')
ORDER BY (city, start_time);

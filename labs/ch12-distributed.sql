-- Chapter 12: Distributed Architecture and High Availability
-- Everything here needs the four-server cluster from docker/cluster (the chapter's lab), so the whole
-- file is a server block. Start the cluster, then run it on ch-s1-r1:
--   cd docker/cluster && docker compose up -d
--   python labs/run_all.py 12 --server http://localhost:8123 --password lumen
-- @server

-- Lab Step 3: check the cluster (expect 4 rows, then the Keeper root)
SELECT cluster, shard_num, replica_num, host_name FROM system.clusters WHERE cluster = 'lumen_cluster';
SELECT * FROM system.zookeeper WHERE path = '/';

-- Lab Step 4: the tables. The book's statements create trips_local in the current database, so
-- switch to lumen first (the Distributed table in Section 12.4 reads lumen.trips_local).
CREATE DATABASE IF NOT EXISTS lumen ON CLUSTER lumen_cluster;
USE lumen;
-- >>> chapters/ch12-distributed/12.2-replication-with-replicatedmergetree-1.sql
CREATE TABLE trips_local ON CLUSTER lumen_cluster
(
    trip_id UInt64, rider_id UInt32, city LowCardinality(String),
    vehicle_id String, vehicle_model LowCardinality(String),
    start_time DateTime, duration_s UInt32, fare Decimal(10, 2)
)
ENGINE = ReplicatedMergeTree('/clickhouse/tables/{shard}/lumen/trips_local', '{replica}')
PARTITION BY toYYYYMM(start_time)
ORDER BY (city, toStartOfDay(start_time), vehicle_model, start_time);

-- >>> chapters/ch12-distributed/12.4-sharding-and-distributed-tables.sql
CREATE TABLE trips ON CLUSTER lumen_cluster AS trips_local
ENGINE = Distributed(lumen_cluster, lumen, trips_local, cityHash64(rider_id));

-- Lab Step 5: load 10 million trips through the Distributed table
INSERT INTO lumen.trips
SELECT number, rand() % 2000000, ['Berlin','Paris','Austin','Lisbon'][number % 4 + 1],
       concat('V', toString(rand() % 50000)), ['S1','S2','E-bike'][number % 3 + 1],
       now() - toIntervalSecond(rand() % 7776000), 60 + rand() % 3600, round(1 + (rand() % 3000) / 100, 2)
FROM numbers(10000000)
SETTINGS distributed_foreground_insert = 1;

-- Lab Step 6: about 5 million rows per shard, the same on both replicas
SELECT hostName() AS host, count() FROM clusterAllReplicas(lumen_cluster, lumen.trips_local) GROUP BY host ORDER BY host;
-- @expect 10000000
SELECT count() FROM lumen.trips;

-- >>> chapters/ch12-distributed/12.2-replication-with-replicatedmergetree-2.sql
SELECT database, table, is_readonly, absolute_delay, queue_size,
       inserts_in_queue, merges_in_queue, active_replicas, total_replicas
FROM system.replicas
WHERE table = 'trips_local';

-- Lab Steps 7 and 8 stop and start containers: follow them in the book, rerunning the queries above.

-- Lab Step 9 and Section 12.7: parallel replicas
SELECT vehicle_id, avg(fare) FROM lumen.trips_local GROUP BY vehicle_id ORDER BY 2 DESC LIMIT 5;
-- >>> chapters/ch12-distributed/12.7-scaling-a-cluster.sql
SET enable_parallel_replicas = 1,
    max_parallel_replicas = 3,
    cluster_for_parallel_replicas = 'lumen_cluster';
SELECT vehicle_id, avg(fare) FROM lumen.trips_local GROUP BY vehicle_id ORDER BY 2 DESC LIMIT 5;

-- Section 12.8 backs up to your own S3 bucket: chapters/ch12-distributed/12.8-failure-and-recovery.sql
-- @end

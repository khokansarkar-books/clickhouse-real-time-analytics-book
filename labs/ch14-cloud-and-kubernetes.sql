-- Chapter 14: ClickHouse Cloud and Kubernetes
-- The lab runs on Kubernetes with the official operator: labs/ch14_kubernetes/ has kind.yaml and
-- lumen.yaml, and the book gives the kind, helm and kubectl commands (chapters/ch14-cloud-and-kubernetes/lab-02.sh,
-- lab-04.sh, lab-05.sh). Then run these statements in clickhouse-client on one ClickHouse pod.
-- @server

-- >>> chapters/ch14-cloud-and-kubernetes/lab-06.sql   (Step 5: find the cluster)
SELECT cluster, shard_num, replica_num, host_name FROM system.clusters;
SELECT * FROM system.macros;

-- >>> chapters/ch14-cloud-and-kubernetes/lab-07.sql
-- Replace <cluster> with the cluster name the first query returned.
-- @skip  Contains the <cluster> placeholder: edit it, then remove this line to run the block.
CREATE DATABASE lumen ON CLUSTER '<cluster>';

-- @skip
CREATE TABLE lumen.trips ON CLUSTER '<cluster>'
(trip_id UInt64, city LowCardinality(String), start_time DateTime, fare Decimal(10, 2))
ENGINE = ReplicatedMergeTree('/clickhouse/tables/{shard}/lumen/trips', '{replica}')
ORDER BY (city, start_time);

-- @skip
INSERT INTO lumen.trips
SELECT number, ['Berlin', 'Paris', 'Austin', 'Lisbon'][number % 4 + 1],
       now() - toIntervalSecond(number % 2592000), round(1 + (number % 3000) / 100, 2)
FROM numbers(5000000);
-- @end

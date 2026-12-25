# Chapter listings

Every code listing in *Mastering ClickHouse* (January 2027 edition), one file per listing, exactly as printed. Files are named by section number; a chapter's hands-on lab listings are `lab-01`, `lab-02` and so on, in the order the lab uses them. Where a section has more than one listing, a number is added (`-1`, `-2`).

Some listings are fragments (a clause, or a query with part elided) or contain a placeholder you replace before running. Their first lines say so. For versions you can run as they are, see [`labs/`](../labs/). Corrections are in [`ERRATA.md`](../ERRATA.md).

277 listings in 20 chapters.


## Chapter 1: Introduction to ClickHouse and Modern Analytics

| File | Section | Language |
| --- | --- | --- |
| [`1.2-oltp-vs-olap-1.sql`](ch01-introduction/1.2-oltp-vs-olap-1.sql) | 1.2 OLTP vs OLAP | SQL |
| [`1.2-oltp-vs-olap-2.sql`](ch01-introduction/1.2-oltp-vs-olap-2.sql) | 1.2 OLTP vs OLAP | SQL |
| [`lab-01.sh`](ch01-introduction/lab-01.sh) | Hands-on lab: your first ClickHouse query | Shell |
| [`lab-02.sh`](ch01-introduction/lab-02.sh) | Hands-on lab: your first ClickHouse query | Shell |
| [`lab-03.sh`](ch01-introduction/lab-03.sh) | Hands-on lab: your first ClickHouse query | Shell |

## Chapter 2: ClickHouse Architecture and Internal Design

| File | Section | Language |
| --- | --- | --- |
| [`2.2-tables-parts-and-the-write-1.sql`](ch02-architecture/2.2-tables-parts-and-the-write-1.sql) | 2.2 Tables, parts and the write path | SQL |
| [`2.2-tables-parts-and-the-write-2.sql`](ch02-architecture/2.2-tables-parts-and-the-write-2.sql) | 2.2 Tables, parts and the write path | SQL |
| [`2.3-granules-marks-and-the-sparse-1.sql`](ch02-architecture/2.3-granules-marks-and-the-sparse-1.sql) | 2.3 Granules, marks and the sparse primary index | SQL |
| [`2.3-granules-marks-and-the-sparse-2.sql`](ch02-architecture/2.3-granules-marks-and-the-sparse-2.sql) | 2.3 Granules, marks and the sparse primary index | SQL |
| [`2.4-compression-and-codecs-1.sql`](ch02-architecture/2.4-compression-and-codecs-1.sql) | 2.4 Compression and codecs | SQL |
| [`2.4-compression-and-codecs-2.sql`](ch02-architecture/2.4-compression-and-codecs-2.sql) | 2.4 Compression and codecs | SQL |
| [`2.5-query-processing-1.sql`](ch02-architecture/2.5-query-processing-1.sql) | 2.5 Query processing | SQL |
| [`2.5-query-processing-2.sql`](ch02-architecture/2.5-query-processing-2.sql) | 2.5 Query processing | SQL |
| [`lab-01.sql`](ch02-architecture/lab-01.sql) | Hands-on lab: look inside a table | SQL |
| [`lab-02.sql`](ch02-architecture/lab-02.sql) | Hands-on lab: look inside a table | SQL |
| [`lab-03.sql`](ch02-architecture/lab-03.sql) | Hands-on lab: look inside a table | SQL |
| [`lab-04.sql`](ch02-architecture/lab-04.sql) | Hands-on lab: look inside a table | SQL |

## Chapter 3: Installation and Development Environment

| File | Section | Language |
| --- | --- | --- |
| [`3.2-installing-clickhouse-locally-1.sh`](ch03-installation/3.2-installing-clickhouse-locally-1.sh) | 3.2 Installing ClickHouse locally | Shell |
| [`3.2-installing-clickhouse-locally-2.sh`](ch03-installation/3.2-installing-clickhouse-locally-2.sh) | 3.2 Installing ClickHouse locally | Shell |
| [`3.2-installing-clickhouse-locally-3.sh`](ch03-installation/3.2-installing-clickhouse-locally-3.sh) | 3.2 Installing ClickHouse locally | Shell |
| [`3.2-installing-clickhouse-locally-4.sh`](ch03-installation/3.2-installing-clickhouse-locally-4.sh) | 3.2 Installing ClickHouse locally | Shell |
| [`3.2-installing-clickhouse-locally-5.yaml`](ch03-installation/3.2-installing-clickhouse-locally-5.yaml) | 3.2 Installing ClickHouse locally | YAML |
| [`3.3-running-clickhouse-in-docker-1.sh`](ch03-installation/3.3-running-clickhouse-in-docker-1.sh) | 3.3 Running ClickHouse in Docker | Shell |
| [`3.3-running-clickhouse-in-docker-2.sh`](ch03-installation/3.3-running-clickhouse-in-docker-2.sh) | 3.3 Running ClickHouse in Docker | Shell |
| [`3.3-running-clickhouse-in-docker-3.yaml`](ch03-installation/3.3-running-clickhouse-in-docker-3.yaml) | 3.3 Running ClickHouse in Docker | YAML |
| [`3.3-running-clickhouse-in-docker-4.sh`](ch03-installation/3.3-running-clickhouse-in-docker-4.sh) | 3.3 Running ClickHouse in Docker | Shell |
| [`3.4-clickhouse-cloud.sh`](ch03-installation/3.4-clickhouse-cloud.sh) | 3.4 ClickHouse Cloud | Shell |
| [`3.5-clickhouse-client-and-clickhousectl.sh`](ch03-installation/3.5-clickhouse-client-and-clickhousectl.sh) | 3.5 clickhouse-client and clickhousectl | Shell |
| [`3.7-connecting-from-python-and-other-1.sh`](ch03-installation/3.7-connecting-from-python-and-other-1.sh) | 3.7 Connecting from Python and other languages | Shell |
| [`3.7-connecting-from-python-and-other-2.py`](ch03-installation/3.7-connecting-from-python-and-other-2.py) | 3.7 Connecting from Python and other languages | Python |
| [`3.7-connecting-from-python-and-other-3.py`](ch03-installation/3.7-connecting-from-python-and-other-3.py) | 3.7 Connecting from Python and other languages | Python |
| [`3.7-connecting-from-python-and-other-4.py`](ch03-installation/3.7-connecting-from-python-and-other-4.py) | 3.7 Connecting from Python and other languages | Python |
| [`3.7-connecting-from-python-and-other-5.py`](ch03-installation/3.7-connecting-from-python-and-other-5.py) | 3.7 Connecting from Python and other languages | Python |
| [`3.8-sample-datasets.sql`](ch03-installation/3.8-sample-datasets.sql) | 3.8 Sample datasets | SQL |
| [`lab-01.py`](ch03-installation/lab-01.py) | Hands-on lab: set up your environment | Python |

## Chapter 4: ClickHouse SQL Fundamentals

| File | Section | Language |
| --- | --- | --- |
| [`4.2-ddl-databases-tables-and-views-1.sql`](ch04-sql-fundamentals/4.2-ddl-databases-tables-and-views-1.sql) | 4.2 DDL: databases, tables and views | SQL |
| [`4.2-ddl-databases-tables-and-views-2.sql`](ch04-sql-fundamentals/4.2-ddl-databases-tables-and-views-2.sql) | 4.2 DDL: databases, tables and views | SQL |
| [`4.2-ddl-databases-tables-and-views-3.sql`](ch04-sql-fundamentals/4.2-ddl-databases-tables-and-views-3.sql) | 4.2 DDL: databases, tables and views | SQL |
| [`4.2-ddl-databases-tables-and-views-4.sql`](ch04-sql-fundamentals/4.2-ddl-databases-tables-and-views-4.sql) | 4.2 DDL: databases, tables and views | SQL |
| [`4.2-ddl-databases-tables-and-views-5.sql`](ch04-sql-fundamentals/4.2-ddl-databases-tables-and-views-5.sql) | 4.2 DDL: databases, tables and views | SQL |
| [`4.2-ddl-databases-tables-and-views-6.sql`](ch04-sql-fundamentals/4.2-ddl-databases-tables-and-views-6.sql) | 4.2 DDL: databases, tables and views | SQL |
| [`4.2-ddl-databases-tables-and-views-7.sql`](ch04-sql-fundamentals/4.2-ddl-databases-tables-and-views-7.sql) | 4.2 DDL: databases, tables and views | SQL |
| [`4.2-ddl-databases-tables-and-views-8.sql`](ch04-sql-fundamentals/4.2-ddl-databases-tables-and-views-8.sql) | 4.2 DDL: databases, tables and views | SQL |
| [`4.2-ddl-databases-tables-and-views-9.sql`](ch04-sql-fundamentals/4.2-ddl-databases-tables-and-views-9.sql) | 4.2 DDL: databases, tables and views | SQL |
| [`4.3-dml-inserting-updating-and-deleting-1.sql`](ch04-sql-fundamentals/4.3-dml-inserting-updating-and-deleting-1.sql) | 4.3 DML: inserting, updating and deleting | SQL |
| [`4.3-dml-inserting-updating-and-deleting-2.sql`](ch04-sql-fundamentals/4.3-dml-inserting-updating-and-deleting-2.sql) | 4.3 DML: inserting, updating and deleting | SQL |
| [`4.3-dml-inserting-updating-and-deleting-3.sql`](ch04-sql-fundamentals/4.3-dml-inserting-updating-and-deleting-3.sql) | 4.3 DML: inserting, updating and deleting | SQL |
| [`4.3-dml-inserting-updating-and-deleting-4.sql`](ch04-sql-fundamentals/4.3-dml-inserting-updating-and-deleting-4.sql) | 4.3 DML: inserting, updating and deleting | SQL |
| [`4.3-dml-inserting-updating-and-deleting-5.sql`](ch04-sql-fundamentals/4.3-dml-inserting-updating-and-deleting-5.sql) | 4.3 DML: inserting, updating and deleting | SQL |
| [`4.3-dml-inserting-updating-and-deleting-6.sql`](ch04-sql-fundamentals/4.3-dml-inserting-updating-and-deleting-6.sql) | 4.3 DML: inserting, updating and deleting | SQL |
| [`4.4-filtering-and-aggregation-1.sql`](ch04-sql-fundamentals/4.4-filtering-and-aggregation-1.sql) | 4.4 Filtering and aggregation | SQL |
| [`4.4-filtering-and-aggregation-2.sql`](ch04-sql-fundamentals/4.4-filtering-and-aggregation-2.sql) | 4.4 Filtering and aggregation | SQL |
| [`4.4-filtering-and-aggregation-3.sql`](ch04-sql-fundamentals/4.4-filtering-and-aggregation-3.sql) | 4.4 Filtering and aggregation | SQL |
| [`4.4-filtering-and-aggregation-4.sql`](ch04-sql-fundamentals/4.4-filtering-and-aggregation-4.sql) | 4.4 Filtering and aggregation | SQL |
| [`4.5-joins-1.sql`](ch04-sql-fundamentals/4.5-joins-1.sql) | 4.5 Joins | SQL |
| [`4.5-joins-2.sql`](ch04-sql-fundamentals/4.5-joins-2.sql) | 4.5 Joins | SQL |
| [`4.5-joins-3.sql`](ch04-sql-fundamentals/4.5-joins-3.sql) | 4.5 Joins | SQL |
| [`4.5-joins-4.sql`](ch04-sql-fundamentals/4.5-joins-4.sql) | 4.5 Joins | SQL |
| [`4.6-window-functions-1.sql`](ch04-sql-fundamentals/4.6-window-functions-1.sql) | 4.6 Window functions | SQL |
| [`4.6-window-functions-2.sql`](ch04-sql-fundamentals/4.6-window-functions-2.sql) | 4.6 Window functions | SQL |
| [`4.6-window-functions-3.sql`](ch04-sql-fundamentals/4.6-window-functions-3.sql) | 4.6 Window functions | SQL |
| [`4.7-arrays-1.sql`](ch04-sql-fundamentals/4.7-arrays-1.sql) | 4.7 Arrays | SQL |
| [`4.7-arrays-2.sql`](ch04-sql-fundamentals/4.7-arrays-2.sql) | 4.7 Arrays | SQL |
| [`4.7-arrays-3.sql`](ch04-sql-fundamentals/4.7-arrays-3.sql) | 4.7 Arrays | SQL |
| [`4.8-json-1.sql`](ch04-sql-fundamentals/4.8-json-1.sql) | 4.8 JSON | SQL |
| [`4.8-json-2.sql`](ch04-sql-fundamentals/4.8-json-2.sql) | 4.8 JSON | SQL |
| [`4.8-json-3.sql`](ch04-sql-fundamentals/4.8-json-3.sql) | 4.8 JSON (fragment) | SQL |
| [`4.9-analytical-functions.sql`](ch04-sql-fundamentals/4.9-analytical-functions.sql) | 4.9 Analytical functions | SQL |
| [`lab-01.sql`](ch04-sql-fundamentals/lab-01.sql) | Hands-on lab: answer Lumen Rides questions with SQL | SQL |

## Chapter 5: Table Engines and the MergeTree Family

| File | Section | Language |
| --- | --- | --- |
| [`5.2-mergetree-in-depth-1.sql`](ch05-table-engines/5.2-mergetree-in-depth-1.sql) | 5.2 MergeTree in depth | SQL |
| [`5.2-mergetree-in-depth-2.sql`](ch05-table-engines/5.2-mergetree-in-depth-2.sql) | 5.2 MergeTree in depth (fragment) | SQL |
| [`5.2-mergetree-in-depth-3.sql`](ch05-table-engines/5.2-mergetree-in-depth-3.sql) | 5.2 MergeTree in depth | SQL |
| [`5.3-replacingmergetree-1.sql`](ch05-table-engines/5.3-replacingmergetree-1.sql) | 5.3 ReplacingMergeTree | SQL |
| [`5.3-replacingmergetree-2.sql`](ch05-table-engines/5.3-replacingmergetree-2.sql) | 5.3 ReplacingMergeTree | SQL |
| [`5.3-replacingmergetree-3.sql`](ch05-table-engines/5.3-replacingmergetree-3.sql) | 5.3 ReplacingMergeTree | SQL |
| [`5.3-replacingmergetree-4.sql`](ch05-table-engines/5.3-replacingmergetree-4.sql) | 5.3 ReplacingMergeTree | SQL |
| [`5.3-replacingmergetree-5.sql`](ch05-table-engines/5.3-replacingmergetree-5.sql) | 5.3 ReplacingMergeTree | SQL |
| [`5.4-summingmergetree-1.sql`](ch05-table-engines/5.4-summingmergetree-1.sql) | 5.4 SummingMergeTree | SQL |
| [`5.4-summingmergetree-2.sql`](ch05-table-engines/5.4-summingmergetree-2.sql) | 5.4 SummingMergeTree | SQL |
| [`5.4-summingmergetree-3.sql`](ch05-table-engines/5.4-summingmergetree-3.sql) | 5.4 SummingMergeTree | SQL |
| [`5.5-aggregatingmergetree-1.sql`](ch05-table-engines/5.5-aggregatingmergetree-1.sql) | 5.5 AggregatingMergeTree | SQL |
| [`5.5-aggregatingmergetree-2.sql`](ch05-table-engines/5.5-aggregatingmergetree-2.sql) | 5.5 AggregatingMergeTree | SQL |
| [`5.5-aggregatingmergetree-3.sql`](ch05-table-engines/5.5-aggregatingmergetree-3.sql) | 5.5 AggregatingMergeTree | SQL |
| [`5.6-collapsingmergetree-and-versionedcollapsingmergetree-1.sql`](ch05-table-engines/5.6-collapsingmergetree-and-versionedcollapsingmergetree-1.sql) | 5.6 CollapsingMergeTree and VersionedCollapsingMergeTree | SQL |
| [`5.6-collapsingmergetree-and-versionedcollapsingmergetree-2.sql`](ch05-table-engines/5.6-collapsingmergetree-and-versionedcollapsingmergetree-2.sql) | 5.6 CollapsingMergeTree and VersionedCollapsingMergeTree | SQL |
| [`5.6-collapsingmergetree-and-versionedcollapsingmergetree-3.sql`](ch05-table-engines/5.6-collapsingmergetree-and-versionedcollapsingmergetree-3.sql) | 5.6 CollapsingMergeTree and VersionedCollapsingMergeTree | SQL |
| [`5.6-collapsingmergetree-and-versionedcollapsingmergetree-4.sql`](ch05-table-engines/5.6-collapsingmergetree-and-versionedcollapsingmergetree-4.sql) | 5.6 CollapsingMergeTree and VersionedCollapsingMergeTree | SQL |
| [`5.6-collapsingmergetree-and-versionedcollapsingmergetree-5.sql`](ch05-table-engines/5.6-collapsingmergetree-and-versionedcollapsingmergetree-5.sql) | 5.6 CollapsingMergeTree and VersionedCollapsingMergeTree (fragment) | SQL |
| [`5.7-replicated-and-shared-variants.sql`](ch05-table-engines/5.7-replicated-and-shared-variants.sql) | 5.7 Replicated and shared variants (fragment) | SQL |
| [`lab-01.sql`](ch05-table-engines/lab-01.sql) | Hands-on lab: watch the engines work | SQL |
| [`lab-02.sql`](ch05-table-engines/lab-02.sql) | Hands-on lab: watch the engines work | SQL |
| [`lab-03.sql`](ch05-table-engines/lab-03.sql) | Hands-on lab: watch the engines work | SQL |

## Chapter 6: Data Modeling and Schema Design

| File | Section | Language |
| --- | --- | --- |
| [`6.2-choosing-the-ordering-key.sql`](ch06-data-modeling/6.2-choosing-the-ordering-key.sql) | 6.2 Choosing the ordering key (fragment) | SQL |
| [`6.3-primary-key-ordering-key-1.sql`](ch06-data-modeling/6.3-primary-key-ordering-key-1.sql) | 6.3 Primary key, ordering key and several access patterns (fragment) | SQL |
| [`6.3-primary-key-ordering-key-2.sql`](ch06-data-modeling/6.3-primary-key-ordering-key-2.sql) | 6.3 Primary key, ordering key and several access patterns | SQL |
| [`6.5-denormalization-joins-and-dictionaries-1.sql`](ch06-data-modeling/6.5-denormalization-joins-and-dictionaries-1.sql) | 6.5 Denormalization, joins and dictionaries | SQL |
| [`6.5-denormalization-joins-and-dictionaries-2.sql`](ch06-data-modeling/6.5-denormalization-joins-and-dictionaries-2.sql) | 6.5 Denormalization, joins and dictionaries | SQL |
| [`6.6-dimensional-modeling-in-clickhouse.sql`](ch06-data-modeling/6.6-dimensional-modeling-in-clickhouse.sql) | 6.6 Dimensional modeling in ClickHouse | SQL |
| [`6.7-ttl-and-the-data-lifecycle.sql`](ch06-data-modeling/6.7-ttl-and-the-data-lifecycle.sql) | 6.7 TTL and the data lifecycle | SQL |
| [`6.8-schema-evolution.sql`](ch06-data-modeling/6.8-schema-evolution.sql) | 6.8 Schema evolution | SQL |
| [`lab-01.sql`](ch06-data-modeling/lab-01.sql) | Hands-on lab: measure the effect of the ordering key | SQL |
| [`lab-02.sql`](ch06-data-modeling/lab-02.sql) | Hands-on lab: measure the effect of the ordering key | SQL |
| [`lab-03.sql`](ch06-data-modeling/lab-03.sql) | Hands-on lab: measure the effect of the ordering key | SQL |
| [`lab-04.sql`](ch06-data-modeling/lab-04.sql) | Hands-on lab: measure the effect of the ordering key | SQL |

## Chapter 7: Data Ingestion and Integration

| File | Section | Language |
| --- | --- | --- |
| [`7.2-batch-inserts.py`](ch07-ingestion/7.2-batch-inserts.py) | 7.2 Batch inserts | Python |
| [`7.3-asynchronous-inserts.sql`](ch07-ingestion/7.3-asynchronous-inserts.sql) | 7.3 Asynchronous inserts | SQL |
| [`7.4-file-formats-and-schema-inference-1.sql`](ch07-ingestion/7.4-file-formats-and-schema-inference-1.sql) | 7.4 File formats and schema inference | SQL |
| [`7.4-file-formats-and-schema-inference-2.sql`](ch07-ingestion/7.4-file-formats-and-schema-inference-2.sql) | 7.4 File formats and schema inference | SQL |
| [`7.5-object-storage-and-s3queue-1.sql`](ch07-ingestion/7.5-object-storage-and-s3queue-1.sql) | 7.5 Object storage and S3Queue | SQL |
| [`7.5-object-storage-and-s3queue-2.sql`](ch07-ingestion/7.5-object-storage-and-s3queue-2.sql) | 7.5 Object storage and S3Queue | SQL |
| [`7.6-ingesting-over-http-1.sh`](ch07-ingestion/7.6-ingesting-over-http-1.sh) | 7.6 Ingesting over HTTP and from APIs | Shell |
| [`7.6-ingesting-over-http-2.sh`](ch07-ingestion/7.6-ingesting-over-http-2.sh) | 7.6 Ingesting over HTTP and from APIs | Shell |
| [`7.6-ingesting-over-http-3.sql`](ch07-ingestion/7.6-ingesting-over-http-3.sql) | 7.6 Ingesting over HTTP and from APIs | SQL |
| [`7.7-reading-postgresql-and-mysql-directly.sql`](ch07-ingestion/7.7-reading-postgresql-and-mysql-directly.sql) | 7.7 Reading PostgreSQL and MySQL directly | SQL |
| [`7.9-deduplication-and-safe-retries.sql`](ch07-ingestion/7.9-deduplication-and-safe-retries.sql) | 7.9 Deduplication and safe retries (fragment) | SQL |
| [`lab-01.sql`](ch07-ingestion/lab-01.sql) | Hands-on lab: compare ingestion methods | SQL |
| [`lab-02.py`](ch07-ingestion/lab-02.py) | Hands-on lab: compare ingestion methods | Python |
| [`lab-03.sql`](ch07-ingestion/lab-03.sql) | Hands-on lab: compare ingestion methods | SQL |
| [`lab-04.sql`](ch07-ingestion/lab-04.sql) | Hands-on lab: compare ingestion methods | SQL |

## Chapter 8: Real-Time Streaming with Apache Kafka

| File | Section | Language |
| --- | --- | --- |
| [`8.3-the-kafka-table-engine-1.json`](ch08-kafka-streaming/8.3-the-kafka-table-engine-1.json) | 8.3 The Kafka table engine and materialized views | JSON |
| [`8.3-the-kafka-table-engine-2.sql`](ch08-kafka-streaming/8.3-the-kafka-table-engine-2.sql) | 8.3 The Kafka table engine and materialized views | SQL |
| [`8.3-the-kafka-table-engine-3.sql`](ch08-kafka-streaming/8.3-the-kafka-table-engine-3.sql) | 8.3 The Kafka table engine and materialized views | SQL |
| [`8.4-event-processing-in-the-pipeline-1.sql`](ch08-kafka-streaming/8.4-event-processing-in-the-pipeline-1.sql) | 8.4 Event processing in the pipeline | SQL |
| [`8.4-event-processing-in-the-pipeline-2.sql`](ch08-kafka-streaming/8.4-event-processing-in-the-pipeline-2.sql) | 8.4 Event processing in the pipeline | SQL |
| [`8.4-event-processing-in-the-pipeline-3.sql`](ch08-kafka-streaming/8.4-event-processing-in-the-pipeline-3.sql) | 8.4 Event processing in the pipeline (partly a fragment) | SQL |
| [`8.4-event-processing-in-the-pipeline-4.sql`](ch08-kafka-streaming/8.4-event-processing-in-the-pipeline-4.sql) | 8.4 Event processing in the pipeline | SQL |
| [`8.5-streaming-cdc-through-kafka-1.json`](ch08-kafka-streaming/8.5-streaming-cdc-through-kafka-1.json) | 8.5 Streaming CDC through Kafka | JSON |
| [`8.5-streaming-cdc-through-kafka-2.sql`](ch08-kafka-streaming/8.5-streaming-cdc-through-kafka-2.sql) | 8.5 Streaming CDC through Kafka | SQL |
| [`8.7-fault-tolerance-scaling-and-monitoring-1.sql`](ch08-kafka-streaming/8.7-fault-tolerance-scaling-and-monitoring-1.sql) | 8.7 Fault tolerance, scaling and monitoring (partly a fragment) | SQL |
| [`8.7-fault-tolerance-scaling-and-monitoring-2.sql`](ch08-kafka-streaming/8.7-fault-tolerance-scaling-and-monitoring-2.sql) | 8.7 Fault tolerance, scaling and monitoring | SQL |
| [`lab-01.yaml`](ch08-kafka-streaming/lab-01.yaml) | Hands-on lab: a Kafka pipeline for Lumen Rides | YAML |
| [`lab-02.sh`](ch08-kafka-streaming/lab-02.sh) | Hands-on lab: a Kafka pipeline for Lumen Rides | Shell |
| [`lab-03.py`](ch08-kafka-streaming/lab-03.py) | Hands-on lab: a Kafka pipeline for Lumen Rides | Python |
| [`lab-04.sql`](ch08-kafka-streaming/lab-04.sql) | Hands-on lab: a Kafka pipeline for Lumen Rides | SQL |

## Chapter 9: Advanced SQL and Analytical Processing

| File | Section | Language |
| --- | --- | --- |
| [`9.1-advanced-joins.sql`](ch09-advanced-sql/9.1-advanced-joins.sql) | 9.1 Advanced joins | SQL |
| [`9.2-approximate-aggregation-1.sql`](ch09-advanced-sql/9.2-approximate-aggregation-1.sql) | 9.2 Approximate aggregation | SQL |
| [`9.2-approximate-aggregation-2.sql`](ch09-advanced-sql/9.2-approximate-aggregation-2.sql) | 9.2 Approximate aggregation | SQL |
| [`9.3-funnels-1.sql`](ch09-advanced-sql/9.3-funnels-1.sql) | 9.3 Funnels | SQL |
| [`9.3-funnels-2.sql`](ch09-advanced-sql/9.3-funnels-2.sql) | 9.3 Funnels (fragment) | SQL |
| [`9.4-retention-and-cohorts-1.sql`](ch09-advanced-sql/9.4-retention-and-cohorts-1.sql) | 9.4 Retention and cohorts | SQL |
| [`9.4-retention-and-cohorts-2.sql`](ch09-advanced-sql/9.4-retention-and-cohorts-2.sql) | 9.4 Retention and cohorts | SQL |
| [`9.5-time-series-analysis-1.sql`](ch09-advanced-sql/9.5-time-series-analysis-1.sql) | 9.5 Time-series analysis | SQL |
| [`9.5-time-series-analysis-2.sql`](ch09-advanced-sql/9.5-time-series-analysis-2.sql) | 9.5 Time-series analysis | SQL |
| [`9.5-time-series-analysis-3.sql`](ch09-advanced-sql/9.5-time-series-analysis-3.sql) | 9.5 Time-series analysis | SQL |
| [`9.5-time-series-analysis-4.sql`](ch09-advanced-sql/9.5-time-series-analysis-4.sql) | 9.5 Time-series analysis | SQL |
| [`9.6-sessionization-1.sql`](ch09-advanced-sql/9.6-sessionization-1.sql) | 9.6 Sessionization | SQL |
| [`9.6-sessionization-2.sql`](ch09-advanced-sql/9.6-sessionization-2.sql) | 9.6 Sessionization | SQL |
| [`9.7-analytical-query-patterns-1.sql`](ch09-advanced-sql/9.7-analytical-query-patterns-1.sql) | 9.7 Analytical query patterns | SQL |
| [`9.7-analytical-query-patterns-2.sql`](ch09-advanced-sql/9.7-analytical-query-patterns-2.sql) | 9.7 Analytical query patterns | SQL |
| [`9.7-analytical-query-patterns-3.sql`](ch09-advanced-sql/9.7-analytical-query-patterns-3.sql) | 9.7 Analytical query patterns | SQL |
| [`9.7-analytical-query-patterns-4.sql`](ch09-advanced-sql/9.7-analytical-query-patterns-4.sql) | 9.7 Analytical query patterns | SQL |
| [`9.7-analytical-query-patterns-5.sql`](ch09-advanced-sql/9.7-analytical-query-patterns-5.sql) | 9.7 Analytical query patterns | SQL |
| [`lab-01.sql`](ch09-advanced-sql/lab-01.sql) | Hands-on lab: product analytics for Lumen Rides | SQL |

## Chapter 10: Materialized Views, Projections and Dictionaries

| File | Section | Language |
| --- | --- | --- |
| [`10.2-incremental-materialized-views-1.sql`](ch10-materialized-views/10.2-incremental-materialized-views-1.sql) | 10.2 Incremental materialized views | SQL |
| [`10.2-incremental-materialized-views-2.sql`](ch10-materialized-views/10.2-incremental-materialized-views-2.sql) | 10.2 Incremental materialized views | SQL |
| [`10.3-designing-pre-aggregated-tables-1.sql`](ch10-materialized-views/10.3-designing-pre-aggregated-tables-1.sql) | 10.3 Designing pre-aggregated tables | SQL |
| [`10.3-designing-pre-aggregated-tables-2.sql`](ch10-materialized-views/10.3-designing-pre-aggregated-tables-2.sql) | 10.3 Designing pre-aggregated tables | SQL |
| [`10.3-designing-pre-aggregated-tables-3.sql`](ch10-materialized-views/10.3-designing-pre-aggregated-tables-3.sql) | 10.3 Designing pre-aggregated tables | SQL |
| [`10.4-refreshable-materialized-views-1.sql`](ch10-materialized-views/10.4-refreshable-materialized-views-1.sql) | 10.4 Refreshable materialized views | SQL |
| [`10.4-refreshable-materialized-views-2.sql`](ch10-materialized-views/10.4-refreshable-materialized-views-2.sql) | 10.4 Refreshable materialized views | SQL |
| [`10.4-refreshable-materialized-views-3.sql`](ch10-materialized-views/10.4-refreshable-materialized-views-3.sql) | 10.4 Refreshable materialized views | SQL |
| [`10.5-projections-1.sql`](ch10-materialized-views/10.5-projections-1.sql) | 10.5 Projections | SQL |
| [`10.5-projections-2.sql`](ch10-materialized-views/10.5-projections-2.sql) | 10.5 Projections | SQL |
| [`10.5-projections-3.sql`](ch10-materialized-views/10.5-projections-3.sql) | 10.5 Projections | SQL |
| [`10.5-projections-4.sql`](ch10-materialized-views/10.5-projections-4.sql) | 10.5 Projections | SQL |
| [`10.6-dictionaries-1.sql`](ch10-materialized-views/10.6-dictionaries-1.sql) | 10.6 Dictionaries | SQL |
| [`10.6-dictionaries-2.sql`](ch10-materialized-views/10.6-dictionaries-2.sql) | 10.6 Dictionaries | SQL |
| [`10.7-the-query-cache.sql`](ch10-materialized-views/10.7-the-query-cache.sql) | 10.7 The query cache | SQL |

## Chapter 11: Performance Tuning and Query Optimization

| File | Section | Language |
| --- | --- | --- |
| [`11.2-finding-slow-queries-1.sql`](ch11-performance-tuning/11.2-finding-slow-queries-1.sql) | 11.2 Finding slow queries | SQL |
| [`11.2-finding-slow-queries-2.sql`](ch11-performance-tuning/11.2-finding-slow-queries-2.sql) | 11.2 Finding slow queries | SQL |
| [`11.3-reading-explain-and-profiling-1.sql`](ch11-performance-tuning/11.3-reading-explain-and-profiling-1.sql) | 11.3 Reading EXPLAIN and profiling a query | SQL |
| [`11.3-reading-explain-and-profiling-2.sql`](ch11-performance-tuning/11.3-reading-explain-and-profiling-2.sql) | 11.3 Reading EXPLAIN and profiling a query (contains a placeholder) | SQL |
| [`11.4-data-skipping-indexes-1.sql`](ch11-performance-tuning/11.4-data-skipping-indexes-1.sql) | 11.4 Data-skipping indexes | SQL |
| [`11.4-data-skipping-indexes-2.sql`](ch11-performance-tuning/11.4-data-skipping-indexes-2.sql) | 11.4 Data-skipping indexes | SQL |
| [`11.5-query-level-optimizations-1.sql`](ch11-performance-tuning/11.5-query-level-optimizations-1.sql) | 11.5 Query-level optimizations (fragments) | SQL |
| [`11.5-query-level-optimizations-2.sql`](ch11-performance-tuning/11.5-query-level-optimizations-2.sql) | 11.5 Query-level optimizations (fragments) | SQL |
| [`11.5-query-level-optimizations-3.sql`](ch11-performance-tuning/11.5-query-level-optimizations-3.sql) | 11.5 Query-level optimizations | SQL |
| [`11.6-memory-optimization.sql`](ch11-performance-tuning/11.6-memory-optimization.sql) | 11.6 Memory optimization | SQL |
| [`11.8-concurrency-and-workloads.sql`](ch11-performance-tuning/11.8-concurrency-and-workloads.sql) | 11.8 Concurrency and workloads | SQL |
| [`11.9-benchmarking.sh`](ch11-performance-tuning/11.9-benchmarking.sh) | 11.9 Benchmarking | Shell |

## Chapter 12: Distributed Architecture and High Availability

| File | Section | Language |
| --- | --- | --- |
| [`12.1-why-distribute-replicas-and-shards.xml`](ch12-distributed/12.1-why-distribute-replicas-and-shards.xml) | 12.1 Why distribute: replicas and shards | XML |
| [`12.2-replication-with-replicatedmergetree-1.sql`](ch12-distributed/12.2-replication-with-replicatedmergetree-1.sql) | 12.2 Replication with ReplicatedMergeTree | SQL |
| [`12.2-replication-with-replicatedmergetree-2.sql`](ch12-distributed/12.2-replication-with-replicatedmergetree-2.sql) | 12.2 Replication with ReplicatedMergeTree | SQL |
| [`12.3-clickhouse-keeper.xml`](ch12-distributed/12.3-clickhouse-keeper.xml) | 12.3 ClickHouse Keeper | XML |
| [`12.4-sharding-and-distributed-tables.sql`](ch12-distributed/12.4-sharding-and-distributed-tables.sql) | 12.4 Sharding and Distributed tables | SQL |
| [`12.7-scaling-a-cluster.sql`](ch12-distributed/12.7-scaling-a-cluster.sql) | 12.7 Scaling a cluster | SQL |
| [`12.8-failure-and-recovery.sql`](ch12-distributed/12.8-failure-and-recovery.sql) | 12.8 Failure and recovery | SQL |
| [`lab-01.yaml`](ch12-distributed/lab-01.yaml) | Lab: Build a 2-shard, 2-replica cluster for Lumen Rides | YAML |
| [`lab-02.sql`](ch12-distributed/lab-02.sql) | Lab: Build a 2-shard, 2-replica cluster for Lumen Rides | SQL |
| [`lab-03.sql`](ch12-distributed/lab-03.sql) | Lab: Build a 2-shard, 2-replica cluster for Lumen Rides | SQL |
| [`lab-04.sql`](ch12-distributed/lab-04.sql) | Lab: Build a 2-shard, 2-replica cluster for Lumen Rides | SQL |

## Chapter 13: Production Data Pipelines

| File | Section | Language |
| --- | --- | --- |
| [`13.2-transformation-options-in-clickhouse-1.sql`](ch13-data-pipelines/13.2-transformation-options-in-clickhouse-1.sql) | 13.2 Transformation options in ClickHouse | SQL |
| [`13.2-transformation-options-in-clickhouse-2.sql`](ch13-data-pipelines/13.2-transformation-options-in-clickhouse-2.sql) | 13.2 Transformation options in ClickHouse | SQL |
| [`13.3-dbt-with-clickhouse-1.yaml`](ch13-data-pipelines/13.3-dbt-with-clickhouse-1.yaml) | 13.3 dbt with ClickHouse | YAML |
| [`13.3-dbt-with-clickhouse-2.sql`](ch13-data-pipelines/13.3-dbt-with-clickhouse-2.sql) | 13.3 dbt with ClickHouse (a dbt model (jinja and sql), not plain sql. see labs/ch13_dbt/.) | SQL |
| [`13.3-dbt-with-clickhouse-3.yaml`](ch13-data-pipelines/13.3-dbt-with-clickhouse-3.yaml) | 13.3 dbt with ClickHouse | YAML |
| [`13.5-idempotency-backfills-and-late-data-1.sql`](ch13-data-pipelines/13.5-idempotency-backfills-and-late-data-1.sql) | 13.5 Idempotency, backfills and late data (fragment) | SQL |
| [`13.5-idempotency-backfills-and-late-data-2.sql`](ch13-data-pipelines/13.5-idempotency-backfills-and-late-data-2.sql) | 13.5 Idempotency, backfills and late data | SQL |
| [`13.7-data-quality-and-monitoring.sql`](ch13-data-pipelines/13.7-data-quality-and-monitoring.sql) | 13.7 Data quality and monitoring | SQL |
| [`lab-01.sql`](ch13-data-pipelines/lab-01.sql) | Lab: A daily pipeline for Lumen Rides | SQL |
| [`lab-02.sql`](ch13-data-pipelines/lab-02.sql) | Lab: A daily pipeline for Lumen Rides | SQL |
| [`lab-03.sql`](ch13-data-pipelines/lab-03.sql) | Lab: A daily pipeline for Lumen Rides | SQL |
| [`lab-04.sql`](ch13-data-pipelines/lab-04.sql) | Lab: A daily pipeline for Lumen Rides | SQL |
| [`lab-05.sql`](ch13-data-pipelines/lab-05.sql) | Lab: A daily pipeline for Lumen Rides | SQL |
| [`lab-06.sql`](ch13-data-pipelines/lab-06.sql) | Lab: A daily pipeline for Lumen Rides | SQL |
| [`lab-07.sql`](ch13-data-pipelines/lab-07.sql) | Lab: A daily pipeline for Lumen Rides | SQL |

## Chapter 14: ClickHouse Cloud and Kubernetes

| File | Section | Language |
| --- | --- | --- |
| [`14.5-clickhouse-on-kubernetes-1.yaml`](ch14-cloud-and-kubernetes/14.5-clickhouse-on-kubernetes-1.yaml) | 14.5 ClickHouse on Kubernetes | YAML |
| [`14.5-clickhouse-on-kubernetes-2.yaml`](ch14-cloud-and-kubernetes/14.5-clickhouse-on-kubernetes-2.yaml) | 14.5 ClickHouse on Kubernetes | YAML |
| [`lab-01.yaml`](ch14-cloud-and-kubernetes/lab-01.yaml) | Lab: ClickHouse on Kubernetes with the official operator | YAML |
| [`lab-02.sh`](ch14-cloud-and-kubernetes/lab-02.sh) | Lab: ClickHouse on Kubernetes with the official operator | Shell |
| [`lab-03.yaml`](ch14-cloud-and-kubernetes/lab-03.yaml) | Lab: ClickHouse on Kubernetes with the official operator (fragment) | YAML |
| [`lab-04.sh`](ch14-cloud-and-kubernetes/lab-04.sh) | Lab: ClickHouse on Kubernetes with the official operator | Shell |
| [`lab-05.sh`](ch14-cloud-and-kubernetes/lab-05.sh) | Lab: ClickHouse on Kubernetes with the official operator (contains a placeholder) | Shell |
| [`lab-06.sql`](ch14-cloud-and-kubernetes/lab-06.sql) | Lab: ClickHouse on Kubernetes with the official operator | SQL |
| [`lab-07.sql`](ch14-cloud-and-kubernetes/lab-07.sql) | Lab: ClickHouse on Kubernetes with the official operator (contains a placeholder) | SQL |

## Chapter 15: Security and Governance

| File | Section | Language |
| --- | --- | --- |
| [`15.2-authentication.sql`](ch15-security/15.2-authentication.sql) | 15.2 Authentication | SQL |
| [`15.3-authorization-roles-and-grants-1.sql`](ch15-security/15.3-authorization-roles-and-grants-1.sql) | 15.3 Authorization: roles and grants | SQL |
| [`15.3-authorization-roles-and-grants-2.sql`](ch15-security/15.3-authorization-roles-and-grants-2.sql) | 15.3 Authorization: roles and grants | SQL |
| [`15.3-authorization-roles-and-grants-3.sql`](ch15-security/15.3-authorization-roles-and-grants-3.sql) | 15.3 Authorization: roles and grants | SQL |
| [`15.4-row-policies-and-masking-1.sql`](ch15-security/15.4-row-policies-and-masking-1.sql) | 15.4 Row policies and masking | SQL |
| [`15.4-row-policies-and-masking-2.sql`](ch15-security/15.4-row-policies-and-masking-2.sql) | 15.4 Row policies and masking | SQL |
| [`15.4-row-policies-and-masking-3.sql`](ch15-security/15.4-row-policies-and-masking-3.sql) | 15.4 Row policies and masking | SQL |
| [`15.4-row-policies-and-masking-4.sql`](ch15-security/15.4-row-policies-and-masking-4.sql) | 15.4 Row policies and masking | SQL |
| [`15.6-auditing.sql`](ch15-security/15.6-auditing.sql) | 15.6 Auditing | SQL |
| [`lab-01.sql`](ch15-security/lab-01.sql) | Lab: Secure the Lumen Rides warehouse | SQL |
| [`lab-02.sql`](ch15-security/lab-02.sql) | Lab: Secure the Lumen Rides warehouse | SQL |
| [`lab-03.sql`](ch15-security/lab-03.sql) | Lab: Secure the Lumen Rides warehouse | SQL |
| [`lab-04.sql`](ch15-security/lab-04.sql) | Lab: Secure the Lumen Rides warehouse | SQL |
| [`lab-05.sql`](ch15-security/lab-05.sql) | Lab: Secure the Lumen Rides warehouse | SQL |
| [`lab-06.sql`](ch15-security/lab-06.sql) | Lab: Secure the Lumen Rides warehouse | SQL |

## Chapter 16: Observability and Monitoring

| File | Section | Language |
| --- | --- | --- |
| [`16.2-the-key-signals-1.sql`](ch16-observability/16.2-the-key-signals-1.sql) | 16.2 The key signals | SQL |
| [`16.2-the-key-signals-2.sql`](ch16-observability/16.2-the-key-signals-2.sql) | 16.2 The key signals | SQL |
| [`16.2-the-key-signals-3.sql`](ch16-observability/16.2-the-key-signals-3.sql) | 16.2 The key signals | SQL |
| [`16.2-the-key-signals-4.sql`](ch16-observability/16.2-the-key-signals-4.sql) | 16.2 The key signals (contains a placeholder) | SQL |
| [`16.3-dashboards-metrics-export-and-alerts.xml`](ch16-observability/16.3-dashboards-metrics-export-and-alerts.xml) | 16.3 Dashboards, metrics export and alerts | XML |
| [`16.6-searching-logs-with-full-text-1.sql`](ch16-observability/16.6-searching-logs-with-full-text-1.sql) | 16.6 Searching logs with full-text indexes | SQL |
| [`16.6-searching-logs-with-full-text-2.sql`](ch16-observability/16.6-searching-logs-with-full-text-2.sql) | 16.6 Searching logs with full-text indexes | SQL |
| [`16.6-searching-logs-with-full-text-3.sql`](ch16-observability/16.6-searching-logs-with-full-text-3.sql) | 16.6 Searching logs with full-text indexes | SQL |
| [`16.7-joining-telemetry-with-business-data.sql`](ch16-observability/16.7-joining-telemetry-with-business-data.sql) | 16.7 Joining telemetry with business data | SQL |
| [`lab-01.sql`](ch16-observability/lab-01.sql) | Lab: Observe ClickHouse, then observe Lumen Rides with ClickStack | SQL |
| [`lab-02.sql`](ch16-observability/lab-02.sql) | Lab: Observe ClickHouse, then observe Lumen Rides with ClickStack | SQL |
| [`lab-03.sh`](ch16-observability/lab-03.sh) | Lab: Observe ClickHouse, then observe Lumen Rides with ClickStack | Shell |
| [`lab-04.sql`](ch16-observability/lab-04.sql) | Lab: Observe ClickHouse, then observe Lumen Rides with ClickStack | SQL |

## Chapter 17: AI and Agentic Applications

| File | Section | Language |
| --- | --- | --- |
| [`17.2-embeddings-and-exact-vector-search-1.sql`](ch17-ai-and-agents/17.2-embeddings-and-exact-vector-search-1.sql) | 17.2 Embeddings and exact vector search | SQL |
| [`17.2-embeddings-and-exact-vector-search-2.sql`](ch17-ai-and-agents/17.2-embeddings-and-exact-vector-search-2.sql) | 17.2 Embeddings and exact vector search (fragment) | SQL |
| [`17.3-approximate-search-hnsw-indexes-1.sql`](ch17-ai-and-agents/17.3-approximate-search-hnsw-indexes-1.sql) | 17.3 Approximate search: HNSW indexes and QBit | SQL |
| [`17.3-approximate-search-hnsw-indexes-2.sql`](ch17-ai-and-agents/17.3-approximate-search-hnsw-indexes-2.sql) | 17.3 Approximate search: HNSW indexes and QBit | SQL |
| [`17.4-hybrid-search.sql`](ch17-ai-and-agents/17.4-hybrid-search.sql) | 17.4 Hybrid search (fragment) | SQL |
| [`17.5-ai-functions-language-models.sql`](ch17-ai-and-agents/17.5-ai-functions-language-models.sql) | 17.5 AI functions: language models in SQL | SQL |
| [`17.7-features-for-machine-learning.sql`](ch17-ai-and-agents/17.7-features-for-machine-learning.sql) | 17.7 Features for machine learning | SQL |
| [`lab-01.sql`](ch17-ai-and-agents/lab-01.sql) | Lab: Semantic search and an agent for Lumen Rides feedback | SQL |
| [`lab-02.sql`](ch17-ai-and-agents/lab-02.sql) | Lab: Semantic search and an agent for Lumen Rides feedback | SQL |
| [`lab-03.sql`](ch17-ai-and-agents/lab-03.sql) | Lab: Semantic search and an agent for Lumen Rides feedback | SQL |
| [`lab-04.sql`](ch17-ai-and-agents/lab-04.sql) | Lab: Semantic search and an agent for Lumen Rides feedback | SQL |
| [`lab-05.sql`](ch17-ai-and-agents/lab-05.sql) | Lab: Semantic search and an agent for Lumen Rides feedback | SQL |
| [`lab-06.sql`](ch17-ai-and-agents/lab-06.sql) | Lab: Semantic search and an agent for Lumen Rides feedback | SQL |

## Chapter 18: The Lakehouse

| File | Section | Language |
| --- | --- | --- |
| [`18.2-reading-open-table-formats-1.sql`](ch18-lakehouse/18.2-reading-open-table-formats-1.sql) | 18.2 Reading open table formats | SQL |
| [`18.2-reading-open-table-formats-2.sql`](ch18-lakehouse/18.2-reading-open-table-formats-2.sql) | 18.2 Reading open table formats | SQL |
| [`18.2-reading-open-table-formats-3.sql`](ch18-lakehouse/18.2-reading-open-table-formats-3.sql) | 18.2 Reading open table formats | SQL |
| [`18.2-reading-open-table-formats-4.sql`](ch18-lakehouse/18.2-reading-open-table-formats-4.sql) | 18.2 Reading open table formats | SQL |
| [`18.3-writing-to-the-lake.sql`](ch18-lakehouse/18.3-writing-to-the-lake.sql) | 18.3 Writing to the lake | SQL |
| [`18.4-what-belongs-in-the-lake-1.sql`](ch18-lakehouse/18.4-what-belongs-in-the-lake-1.sql) | 18.4 What belongs in the lake, and what in ClickHouse | SQL |
| [`18.4-what-belongs-in-the-lake-2.sql`](ch18-lakehouse/18.4-what-belongs-in-the-lake-2.sql) | 18.4 What belongs in the lake, and what in ClickHouse | SQL |
| [`lab-01.sql`](ch18-lakehouse/lab-01.sql) | Lab: Lake tables from ClickHouse | SQL |
| [`lab-02.sql`](ch18-lakehouse/lab-02.sql) | Lab: Lake tables from ClickHouse | SQL |
| [`lab-03.sql`](ch18-lakehouse/lab-03.sql) | Lab: Lake tables from ClickHouse | SQL |
| [`lab-04.sql`](ch18-lakehouse/lab-04.sql) | Lab: Lake tables from ClickHouse (contains a placeholder) | SQL |

## Chapter 19: Enterprise Patterns and Case Studies

| File | Section | Language |
| --- | --- | --- |
| [`lab-01.sql`](ch19-enterprise-patterns/lab-01.sql) | Lab: Multi-tenant partner analytics | SQL |
| [`lab-02.sql`](ch19-enterprise-patterns/lab-02.sql) | Lab: Multi-tenant partner analytics | SQL |
| [`lab-03.sql`](ch19-enterprise-patterns/lab-03.sql) | Lab: Multi-tenant partner analytics | SQL |
| [`lab-04.sql`](ch19-enterprise-patterns/lab-04.sql) | Lab: Multi-tenant partner analytics | SQL |
| [`lab-05.sql`](ch19-enterprise-patterns/lab-05.sql) | Lab: Multi-tenant partner analytics | SQL |
| [`lab-06.sql`](ch19-enterprise-patterns/lab-06.sql) | Lab: Multi-tenant partner analytics | SQL |
| [`lab-07.sql`](ch19-enterprise-patterns/lab-07.sql) | Lab: Multi-tenant partner analytics | SQL |

## Chapter 20: Best Practices and Capstone

| File | Section | Language |
| --- | --- | --- |
| [`20.8-capstone-project-lumen-rides-live-1.yaml`](ch20-best-practices-capstone/20.8-capstone-project-lumen-rides-live-1.yaml) | 20.8 Capstone project: Lumen Rides Live Ops | YAML |
| [`20.8-capstone-project-lumen-rides-live-2.py`](ch20-best-practices-capstone/20.8-capstone-project-lumen-rides-live-2.py) | 20.8 Capstone project: Lumen Rides Live Ops | Python |
| [`20.8-capstone-project-lumen-rides-live-3.sql`](ch20-best-practices-capstone/20.8-capstone-project-lumen-rides-live-3.sql) | 20.8 Capstone project: Lumen Rides Live Ops | SQL |

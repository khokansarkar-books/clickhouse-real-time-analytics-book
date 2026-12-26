# Errata and notes

Corrections to the code printed in *Mastering ClickHouse* (January 2027 edition), the pieces this repository adds, and what has and has not been tested.

The listings in [`chapters/`](chapters/) match the book as printed. The corrections below were made in the book on 26 December 2026, so `chapters/` shows the corrected listings. If your copy is older and still has the code in the "Problem" column, use the fix. The runnable versions in [`labs/`](labs/) mark each fix with `CORRECTION`. If you find another problem, please open an issue with the section number and the error message.

## Corrections (in the book from 26 December 2026)

| Section | File | Problem | Fix |
| --- | --- | --- | --- |
| 4.3 | `ch04-sql-fundamentals/4.3-dml-inserting-updating-and-deleting-5.sql` | `ALTER TABLE riders MODIFY SETTING enable_block_number_column = 1, enable_block_offset_column = 1` is refused. These two settings can be set only when a table is created; `MODIFY SETTING` can only switch both off. | Create the table with `SETTINGS enable_block_number_column = 1, enable_block_offset_column = 1`, or copy it into a new table that has them and swap the tables (`labs/ch04-sql-fundamentals.sql`). |
| 8.7 | `ch08-kafka-streaming/8.7-fault-tolerance-scaling-and-monitoring-1.sql` | After `DETACH TABLE trip_events_queue`, the `CREATE MATERIALIZED VIEW ... FROM trip_events_queue` fails, because a view cannot be created over a detached table. | `ATTACH TABLE trip_events_queue` first, then create the new view. With no view attached the queue reads nothing, and reading resumes from the last committed offset when the view is created. |
| 9.2 | `ch09-advanced-sql/9.2-approximate-aggregation-1.sql` | `quantileTDigest(0.95)(fare)` fails: `quantileTDigest` does not accept `Decimal` columns. | `quantileTDigest(0.95)(toFloat64(fare))`. (`quantile` and `quantileExact` accept `Decimal` as printed.) |
| 10.3 | `ch10-materialized-views/10.3-designing-pre-aggregated-tables-1.sql` | `revenue SimpleAggregateFunction(sum, Decimal(18, 2))` is refused: `sum` of a `Decimal` returns `Decimal(38, 2)`, and the column type must match. | `revenue SimpleAggregateFunction(sum, Decimal(38, 2))`. |
| 17, lab Step 3 | `ch17-ai-and-agents/lab-03.sql` | `ALTER TABLE lumen.feedback UPDATE embedding = aiEmbed(...)` is refused: ClickHouse does not allow AI functions in mutations, keys, TTL, skip indexes or projections. | Build an embedded copy with `INSERT INTO ... SELECT ..., aiEmbed(text, 'nomic-embed-text')`, then `EXCHANGE TABLES` (`labs/ch17-ai-and-agents.sql`). |
| 18, lab Step 3 | `ch18-lakehouse/lab-03.sql` | `trips UInt64` in the `IcebergLocal` table is refused when you insert: Iceberg's widest integer is the signed 64-bit `long`. The same applies to `lake.city_daily` in Section 18.3. | Use `trips Int64`. |

Items 10.3 and 18 were found with the ClickHouse 26.12 engine (see "How this was tested"). They may behave differently on 26.8, but the fixes work on both.

## Notes for the labs

- **Chapter 7 lab:** `vehicle_telemetry` (Section 5.2) deletes rows 90 days after `ts`. The lab inserts rows dated 11 December 2026, so from mid-March 2027 merges remove them soon after you insert them. Change the dates in the script to recent ones if your part counts drop.
- **Chapter 8 lab, Step 7:** Kafka tables do not support `ALTER TABLE ... MODIFY SETTING`. To turn on `kafka_handle_error_mode = 'stream'`, detach or drop the queue table and create it again with the setting. `labs/ch08-kafka-streaming.sql` creates it with the setting from the start.
- **Chapter 12 lab, Step 1:** the lab asks for the `zookeeper` section "from Section 12.1", but Section 12.1 shows only `remote_servers` and `macros`. `docker/cluster/cluster.xml` has the complete file, with the Keeper hosts and the user and password from Step 2.
- **Chapter 12 lab, Step 4:** run `USE lumen` before the Section 12.2 statement, so `trips_local` is created in the `lumen` database that the Distributed table and Step 6 use.
- **Chapter 13, Section 13.5:** replacing partition `202612` assumes a mart partitioned by month. The lab's `mart_city_daily` has no partition key, so `labs/ch13-data-pipelines.sql` recreates it with `PARTITION BY toYYYYMM(day)` before that step.
- **Chapter 13 lab, Step 7:** recent releases refuse `REPLACE PARTITION` from an empty source table, to protect the destination's data. If `stg_trips` is still empty (the refreshable view has not run yet), wait for the refresh first.

## Pieces added in this repository

The book uses these without showing them. The labs add them as setup, marked "not in the book":

- Sample data for each chapter, from the Chapter 2 generator (`labs/common/trips.sql`) and the denormalized table of Section 6.5 (`labs/common/trips_denormalized.sql`), with 2 million trips instead of 20 million.
- Chapter 4: the `vehicle_telemetry`, `city_dict`, `trips_with_tags` and `trip_paths` tables and the Parquet file the section examples read.
- Chapter 8: the `kafka_errors` dead-letter table and the `riders_cdc_queue` Kafka table.
- Chapter 10: the target tables of the refreshable views (`top_riders`, `rider_daily`, `rider_segments`) and the `lumen.vehicles` table behind the dictionary.
- Chapter 12: the complete cluster configuration in `docker/cluster/`.
- Chapter 13: a dbt project for lab Step 8 in `labs/ch13_dbt/`.
- Chapter 14: `kind.yaml` and `lumen.yaml` for the lab in `labs/ch14_kubernetes/`.
- Where the book elides part of a query (`...`) or continues an earlier one, the lab repeats the missing part so it runs.

`labs/ch17-ai-and-agents.sql` does not run Section 17.7: it reads `lumen.rider_features_daily`, which the book describes but does not build.

## How this was tested

Tested on 26 December 2026.

- **Every listing parses:** `python tools/check_listings.py` parses all 277 listings with ClickHouse's own SQL parser, Python's parser and YAML, JSON, XML and shell checks. It skips the 22 listings marked as fragments or placeholders.
- **Every chapter lab runs:** `python labs/run_all.py` runs 406 statements across the 20 chapters on [chDB](https://github.com/chdb-io/chdb) 4.6.0, the ClickHouse engine in-process. That engine is release 26.12.1, newer than the book's 26.8 LTS. All statements pass, including the results the labs check, such as row counts.
- **Not run here (113 statements):**
  - statements that need a ClickHouse server: users, roles, grants, row policies, quotas, `system.query_log`, workloads, storage policies;
  - the Chapter 12 cluster;
  - Kafka data flow (the Chapter 8 tables and views are created and checked, but no messages flow);
  - object storage, PostgreSQL, web APIs and AWS Glue;
  - AI functions with Ollama;
  - the public lake datasets in Chapter 18, which need internet access (run them with `python labs/run_all.py 18`).
- **Not tested at all:**
  - the Docker Compose files in `docker/`;
  - the Kubernetes lab (Chapter 14);
  - the dbt project (Chapter 13);
  - the Python scripts in `labs/` against a server;
  - ClickHouse Cloud.

  Run the server blocks against your own server with `python labs/run_all.py --server http://localhost:8123 --user lumen --password lumen_dev_password`.

# Labs

One runnable SQL file for each chapter of *Mastering ClickHouse*. Each file holds the chapter's listings in book order, plus the chapter's hands-on lab. Setup the book takes for granted, such as sample data and tables from earlier chapters, is marked "not in the book". Corrections are marked `CORRECTION` and listed in [`../ERRATA.md`](../ERRATA.md).

## Run them on chDB (nothing to install but Python)

[chDB](https://github.com/chdb-io/chdb) is the ClickHouse engine as a Python package. Each chapter runs in a fresh, empty session.

```bash
pip install chdb
python labs/run_all.py            # all 20 chapters, about a minute
python labs/run_all.py 4 9        # only chapters 4 and 9
python labs/run_all.py -v 5       # print each statement and its result
```

Expected result: every statement that runs on chDB passes (`0 failed`), including the results the labs check, such as row counts. The rest are reported as "not run here":

- statements that need a ClickHouse server;
- the public datasets in Chapter 18, which need internet access (add `--offline` to skip them);
- fragments.

## Run them on your ClickHouse server

Start the development server from Chapter 3 with `docker compose up -d` in [`../docker/`](../docker/), then:

```bash
pip install clickhouse-connect
python labs/run_all.py 15 --server http://localhost:8123 --user lumen --password lumen_dev_password
```

On a server, the `-- @server` blocks run too: users, roles and row policies, `system.query_log`, workloads and AI functions. Run one chapter at a time. The early chapters create tables in the `default` database, so drop them between chapters, or use a fresh container (`docker compose down`, then delete `docker/data`).

## What is in each file

| File | Runs on chDB | Needs a server or other tools for |
| --- | --- | --- |
| `ch01-introduction.sql` | All, with the `clickhouse local` lab queries as SQL | – |
| `ch02-architecture.sql` | All (20 million rows, as in the book) | `system.query_log` |
| `ch03-installation.sql` | Lab Steps 3 and 4 | Docker and the browser (Steps 1, 2, 6); `ch03_first_query.py` (Step 5) |
| `ch04-sql-fundamentals.sql` | All | Your own S3 bucket |
| `ch05-table-engines.sql` | All | – |
| `ch06-data-modeling.sql` | All, with the lab's projection step | A storage policy with a `warm` volume |
| `ch07-ingestion.sql` | File formats, deduplication, lab Step 5 | Users, S3, S3Queue, web APIs, PostgreSQL; `ch07_compare_inserts.py` (Steps 2 to 4) |
| `ch08-kafka-streaming.sql` | Every Kafka table and view is created and checked | A Kafka broker (`docker compose --profile kafka up -d`) and `ch08_produce_trips.py` |
| `ch09-advanced-sql.sql` | All, with lab Steps 1 to 5 | – |
| `ch10-materialized-views.sql` | All, with lab Steps 1 to 7 | – |
| `ch11-performance-tuning.sql` | All, with lab Queries A to C | `system.query_log`, users and workloads |
| `ch12-distributed.sql` | – | The four-server cluster in `../docker/cluster/` |
| `ch13-data-pipelines.sql` | All, with lab Steps 1 to 7 | dbt (`ch13_dbt/`, Step 8) |
| `ch14-cloud-and-kubernetes.sql` | – | Kubernetes (`ch14_kubernetes/`) |
| `ch15-security.sql` | The lab's tables and data | Users, roles, row policies and quotas |
| `ch16-observability.sql` | Parts, full-text search, lab Step 1 | `system.query_log`; ClickStack for Steps 3 and 4 |
| `ch17-ai-and-agents.sql` | The feedback tables and data | Ollama and a server for the AI functions |
| `ch18-lakehouse.sql` | Your own Iceberg table and time travel (Steps 3 to 5) | Internet access for Steps 1, 2 and 6 |
| `ch19-enterprise-patterns.sql` | Steps 1 to 5 | Users, row policies and quotas (Steps 6 and 7) |
| `ch20-best-practices-capstone.sql` | The capstone's Kafka table | The capstone's Docker Compose setup |

## Markers in the files

The runner reads a few comments:

- `-- @server` … `-- @end` marks statements that need a ClickHouse server.
- `-- @chdb` marks statements that run on chDB only.
- `-- @online` marks statements that read public datasets on the internet.
- `-- @skip` marks a fragment, or a statement you edit before running (for example one with a placeholder).
- `-- @expect N` checks that a statement returns N, a number printed in the book or a check that should hold.
- `-- @expect-error CODE` marks a statement the book shows failing, or a printed statement the correction replaces.
- `-- @repeat N` runs a statement N times, for steps such as "run this 200 times".
- `-- @set name` saves a value, which later statements use as `{{name}}`.
- `-- @include file` reads in shared setup from `common/`.

Files the labs write go to `labs/data/`. Git ignores them.

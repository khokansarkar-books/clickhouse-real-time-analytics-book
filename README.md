<p align="center">
  <a href="https://www.amazon.com/dp/B0HW34T51Z"><img src="docs/images/cover-360.jpg" width="240" alt="Mastering ClickHouse book cover"></a>
</p>

<h1 align="center">Mastering ClickHouse</h1>

<p align="center">
  <b>The Complete Guide to Real-Time Analytics, Data Engineering, Database Architecture, and AI Applications</b><br>
  Companion code for the book by Khokan Sarkar<br>
  January 2027 edition · Data & AI Mastering Series, Book 1
</p>

<p align="center">
  <a href="https://www.amazon.com/dp/B0HW34T51Z"><b>Get the Kindle edition on Amazon</b></a>
</p>

## About the book

ClickHouse answers queries over billions of rows in milliseconds. *Mastering ClickHouse* teaches how it works, when it is the right choice, and how to run it reliably. You follow Lumen Rides, a fictional ride-sharing company, from its first table to a production analytics platform, with a hands-on lab in every chapter. The examples are tested on ClickHouse 26.8 LTS, and the January 2027 edition notes the changes up to release 26.11.

## What you will build

- A Lumen Rides `trips` table, loaded with millions of generated trips, and the SQL to answer the business's questions about it
- Tables that use the right MergeTree engine and ordering key, measured against the alternatives
- Ingestion from files, object storage, PostgreSQL and a Kafka pipeline with a dead-letter table
- Funnels, retention cohorts, sessions and anomaly detection in SQL
- Materialized views, projections, dictionaries and chained refreshable views that speed up a dashboard
- A two-shard, two-replica cluster with ClickHouse Keeper, on Docker Compose
- A tested daily pipeline, with an idempotent partition rebuild and a dbt version
- A secured warehouse with roles, column grants, row policies and quotas
- Semantic search over rider feedback with embeddings and an HNSW index, and a safe user for an AI agent
- An Iceberg table written from ClickHouse, with time travel
- Multi-tenant partner analytics with per-tenant isolation and quotas

## What is in this repository

| Folder | Contents |
| --- | --- |
| [`chapters/`](chapters/) | All 277 code listings, exactly as printed, one file per listing, named by section number ([index](chapters/README.md)) |
| [`labs/`](labs/) | One runnable file per chapter, with the chapter's listings and its hands-on lab, plus `run_all.py` to run them ([how to run](labs/README.md)) |
| [`docker/`](docker/) | The development server from Chapter 3 (with an optional Kafka broker for Chapter 8), and the four-server cluster for Chapter 12 |
| [`tools/`](tools/) | `check_listings.py`, which checks that every listing parses |
| [`ERRATA.md`](ERRATA.md) | Corrections to printed listings, the pieces this repository adds, and what has been tested |

## Requirements

- **To run the labs with no setup:** Python 3.9 or later and `pip install chdb`. [chDB](https://github.com/chdb-io/chdb) is the ClickHouse engine as a Python package.
- **For the server chapters:** Docker with Docker Compose, for ClickHouse 26.8 as in the book. Chapters 8, 12 and 16 also start Kafka, a cluster or ClickStack in Docker. Chapter 14 needs kind, kubectl and Helm, and Chapter 17 needs [Ollama](https://ollama.com).

## Run it

```bash
git clone https://github.com/khokansarkar-books/clickhouse-real-time-analytics-book.git
cd clickhouse-real-time-analytics-book
pip install -r labs/requirements.txt

python labs/run_all.py          # every chapter on chDB, about a minute
python labs/run_all.py 9        # one chapter
python tools/check_listings.py  # every listing parses
```

**Expected result:** `0 failed`. Statements that need a server, internet access or another tool are reported as "not run here". To run those too, start the server and pass its address:

```bash
cd docker && docker compose up -d && cd ..
python labs/run_all.py 15 --server http://localhost:8123 --user lumen --password lumen_dev_password
```

Run the server chapters one at a time. [`labs/README.md`](labs/README.md) explains what each chapter needs.

## Clean up

chDB runs in a temporary folder that is deleted after each chapter. Files the labs export go to `labs/data/`, which Git ignores. For the Docker setups, run `docker compose down` in `docker/`, delete `docker/data` to remove the data, and run `docker compose down -v` in `docker/cluster/`.

## From the book

<p align="center"><img src="docs/images/fig-1.3-ecosystem.png" width="720" alt="ClickHouse connects streams, databases, files and telemetry to BI, observability, AI applications and products"></p>
<p align="center"><i>Figure 1.3: One engine connects the whole data stack</i></p>

<p align="center"><img src="docs/images/fig-2.3-sparse-index.png" width="720" alt="The sparse primary index selects one granule of eight for a query on Pune and 1 December"></p>
<p align="center"><i>Figure 2.3: The sparse primary index narrows a query to the granules it needs</i></p>

<p align="center"><img src="docs/images/fig-19.4-lumen-rides-platform.png" width="720" alt="The Lumen Rides platform: sources, ingestion, storage and transformation, and serving, with governance, operations and platform layers"></p>
<p align="center"><i>Figure 19.4: The finished Lumen Rides platform on one page</i></p>

<p align="center">
  <a href="https://www.amazon.com/dp/B0HW34T51Z"><b>Get Mastering ClickHouse on Amazon (Kindle)</b></a>
</p>

## On the website

- [Posts from this book](https://khokansarkar-books.github.io/books/clickhouse-real-time-analytics/#posts): short, practical fixes for real problems

## Also in the Data & AI Mastering Series

- [Mastering Microsoft Fabric and Fabric IQ](https://www.amazon.com/dp/B0HW2NZ1LL)
- [Mastering DuckDB and MotherDuck](https://www.amazon.com/dp/B0HWZZ7B24)
- [Mastering Enterprise Ontology and Knowledge Graphs](https://www.amazon.com/dp/B0HX15Z84L)

[See all of Khokan Sarkar's Mastering books on Amazon](https://www.amazon.com/s?k=Khokan+Sarkar+Mastering)

## Licence and trademarks

The code is under the [MIT licence](LICENSE). The book's text, diagrams, cover and the images in `docs/images` are copyright Khokan Sarkar, all rights reserved.

ClickHouse is a trademark of its owner. This is an independent project, not affiliated with or endorsed by ClickHouse, Inc.

Found a problem? [Open an issue](../../issues) with the section number and the error message.

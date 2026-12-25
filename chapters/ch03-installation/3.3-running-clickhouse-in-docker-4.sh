# Mastering ClickHouse, Chapter 3: Section 3.3 (The book's Docker Compose setup)
# Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

$ docker compose up -d
$ docker compose exec clickhouse clickhouse-client --user lumen --password lumen_dev_password
$ docker compose down

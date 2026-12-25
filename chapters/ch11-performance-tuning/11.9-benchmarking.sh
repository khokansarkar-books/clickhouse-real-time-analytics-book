# Mastering ClickHouse, Chapter 11: Section 11.9 (clickhouse-benchmark)
# Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

$ clickhouse-benchmark --host localhost --user lumen --password lumen_dev_password \
    --concurrency 8 --iterations 200 < dashboard_queries.sql

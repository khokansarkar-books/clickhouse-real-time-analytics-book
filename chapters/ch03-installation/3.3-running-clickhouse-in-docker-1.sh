# Mastering ClickHouse, Chapter 3: Section 3.3 (A quick start)
# Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

$ docker run -d --name ch \
    --ulimit nofile=262144:262144 \
    -e CLICKHOUSE_PASSWORD=changeme \
    -p 8123:8123 -p 9000:9000 \
    clickhouse/clickhouse-server:26.8

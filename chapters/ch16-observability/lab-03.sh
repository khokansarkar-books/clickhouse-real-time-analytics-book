# Mastering ClickHouse, Chapter 16: Lab: Observe ClickHouse, then observe Lumen Rides with ClickStack (Part B: ClickStack)
# Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

docker run --name clickstack \
  -p 8123:8123 -p 8080:8080 -p 4317:4317 -p 4318:4318 \
  clickhouse/clickstack-all-in-one:latest

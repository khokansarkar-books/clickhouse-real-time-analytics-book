# Mastering ClickHouse, Chapter 3: Section 3.3 (A quick start)
# Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

$ curl 'http://localhost:8123/?user=default&password=changeme' --data-binary 'SELECT version()'
$ docker exec -it ch clickhouse-client --password changeme

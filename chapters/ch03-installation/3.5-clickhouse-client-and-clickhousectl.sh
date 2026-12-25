# Mastering ClickHouse, Chapter 3: Section 3.5 (clickhouse-client)
# Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

# Interactive session
$ clickhouse-client --host localhost --user lumen --password

# Run one query and exit
$ clickhouse-client --query "SELECT count() FROM lumen.trips"

# Run a file of statements
$ clickhouse-client --multiquery < setup.sql

# Load a CSV file into a table
$ clickhouse-client --query "INSERT INTO lumen.trips FORMAT CSVWithNames" < trips.csv

# Export query results as Parquet
$ clickhouse-client --query "SELECT * FROM lumen.trips FORMAT Parquet" > trips.parquet

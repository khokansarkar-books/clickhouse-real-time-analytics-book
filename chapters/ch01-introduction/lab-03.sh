# Mastering ClickHouse, Chapter 1: Hands-on lab: your first ClickHouse query
# Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

$ printf 'trip_id,city,duration_s\n1,Pune,620\n2,Berlin,410\n3,Pune,955\n' > trips.csv
$ ./clickhouse local --query "SELECT city, avg(duration_s) FROM file('trips.csv') GROUP BY city"

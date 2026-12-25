# Mastering ClickHouse, Chapter 1: Hands-on lab: your first ClickHouse query
# Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

$ ./clickhouse local --query "
SELECT
    ['Pune','Berlin','Austin','Lisbon'][number % 4 + 1] AS city,
    count() AS trips,
    round(avg(number % 1800 + 120)) AS avg_duration_s
FROM numbers(100000000)
GROUP BY city
ORDER BY trips DESC"

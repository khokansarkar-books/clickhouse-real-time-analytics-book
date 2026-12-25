# Mastering ClickHouse, Chapter 3: Section 3.7 (Python with clickhouse-connect)
# Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

import clickhouse_connect

client = clickhouse_connect.get_client(
    host="localhost", port=8123,
    username="lumen", password="lumen_dev_password",
    database="lumen",
)

result = client.query("SELECT city, count() AS trips FROM trips GROUP BY city")
for city, trips in result.result_rows:
    print(city, trips)

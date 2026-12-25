# Mastering ClickHouse, Chapter 3: Hands-on lab: set up your environment
# Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

import clickhouse_connect

client = clickhouse_connect.get_client(
    host="localhost", username="lumen",
    password="lumen_dev_password", database="lumen",
)
df = client.query_df("""
    SELECT city, count() AS trips, round(avg(duration_s) / 60, 1) AS avg_minutes
    FROM trips GROUP BY city ORDER BY trips DESC
""")
print(df)

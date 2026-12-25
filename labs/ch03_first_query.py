"""Chapter 3 lab, Step 5: query the lumen.trips table from Python.

Needs the Docker Compose server from docker/ (docker compose up -d) and the trips table from the
lab's Steps 3 and 4 (labs/ch03-installation-and-development-environment.sql).
    pip install clickhouse-connect pandas
    python labs/ch03_first_query.py
"""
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

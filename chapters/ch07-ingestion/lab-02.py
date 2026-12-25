# Mastering ClickHouse, Chapter 7: Hands-on lab: compare ingestion methods
# Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

import clickhouse_connect, random, datetime

client = clickhouse_connect.get_client(host="localhost", username="lumen",
                                       password="lumen_dev_password", database="lumen")

def rows(n):
    now = datetime.datetime(2026, 12, 11, 8, 0, 0)
    return [[f"SC-{random.randint(1, 5000)}", now + datetime.timedelta(seconds=i),
             18.5 + random.random() / 10, 73.8 + random.random() / 10,
             random.randint(5, 100), random.random() * 25] for i in range(n)]

for _ in range(2000):
    client.insert("tel_single", rows(100), settings={"async_insert": 0})

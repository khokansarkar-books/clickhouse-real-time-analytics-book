"""Chapter 7 lab, Steps 2 to 4: insert the same 200,000 telemetry rows three ways and count parts.

Needs the Docker Compose server from docker/ and, in the lumen database, vehicle_telemetry from
Section 5.2 and the tel_single, tel_async and tel_batch copies from the lab's Step 1.
    pip install clickhouse-connect
    python labs/ch07_compare_inserts.py
"""
import clickhouse_connect, random, datetime

client = clickhouse_connect.get_client(host="localhost", username="lumen",
                                       password="lumen_dev_password", database="lumen")


def rows(n):
    now = datetime.datetime(2026, 12, 11, 8, 0, 0)
    return [[f"SC-{random.randint(1, 5000)}", now + datetime.timedelta(seconds=i),
             18.5 + random.random() / 10, 73.8 + random.random() / 10,
             random.randint(5, 100), random.random() * 25] for i in range(n)]


def parts(table):
    return client.command(f"SELECT count() FROM system.parts WHERE database = 'lumen' AND table = '{table}' AND active")


# Step 2: 2,000 small synchronous inserts of 100 rows each
for _ in range(2000):
    client.insert("tel_single", rows(100), settings={"async_insert": 0})
print("tel_single parts:", parts("tel_single"))

# Step 3: the same with asynchronous inserts (run this from several terminals at once to see
# the buffer combine inserts from different clients)
for _ in range(2000):
    client.insert("tel_async", rows(100), settings={"async_insert": 1, "wait_for_async_insert": 1})
print("tel_async parts:", parts("tel_async"))

# Step 4: one batch of 200,000 rows
client.insert("tel_batch", rows(200000))
print("tel_batch parts:", parts("tel_batch"))

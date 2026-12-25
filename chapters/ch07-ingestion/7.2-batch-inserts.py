# Mastering ClickHouse, Chapter 7: Section 7.2
# Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

import clickhouse_connect

client = clickhouse_connect.get_client(host="localhost", username="lumen",
                                       password="lumen_dev_password", database="lumen")

batch = []
for trip in completed_trips():          # your application's data source
    batch.append([trip.id, trip.city, trip.vehicle_id, trip.start_time,
                  trip.duration_s, trip.fare])
    if len(batch) >= 50_000:
        client.insert("trips", batch,
                      column_names=["trip_id", "city", "vehicle_id",
                                    "start_time", "duration_s", "fare"])
        batch.clear()
if batch:
    client.insert("trips", batch, column_names=["trip_id", "city", "vehicle_id",
                                                "start_time", "duration_s", "fare"])

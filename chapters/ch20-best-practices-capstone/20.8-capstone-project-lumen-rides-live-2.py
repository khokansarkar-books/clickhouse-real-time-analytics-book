# Mastering ClickHouse, Chapter 20: Section 20.8 (Milestone 2: Ingestion)
# Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

import json, random, time
from datetime import datetime, timedelta, timezone
from confluent_kafka import Producer

p = Producer({"bootstrap.servers": "localhost:19092"})
cities = ["Berlin", "Paris", "Austin", "Lisbon"]
trip = 0
while True:
    trip += 1
    late = random.random() < 0.02
    ts = datetime.now(timezone.utc) - timedelta(minutes=random.randint(30, 300) if late else 0)
    event = {"trip_id": trip, "rider_id": random.randint(1, 200000),
             "city": random.choice(cities), "event_type": "trip_started",
             "event_time": ts.strftime("%Y-%m-%d %H:%M:%S"), "fare": 0}
    p.produce("trip_events", json.dumps(event))
    # ... emit trip_ended with a fare a few minutes later, battery_low and feedback events
    p.poll(0)
    time.sleep(0.005)

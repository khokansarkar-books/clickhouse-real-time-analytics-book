"""Chapter 8 lab, Step 4: produce 100,000 completed-trip events to the trip-events topic.

Kafka advertises itself as kafka:9092 inside the Compose network, so run this from a container on
that network, or expose Kafka's port to your machine (see the book).
    pip install kafka-python
    python labs/ch08_produce_trips.py
"""
import json, random, datetime
from kafka import KafkaProducer

producer = KafkaProducer(bootstrap_servers="kafka:9092",
                         value_serializer=lambda v: json.dumps(v).encode())
cities = ["Pune", "Berlin", "Austin", "Lisbon", "Seoul"]
for i in range(100_000):
    producer.send("trip-events", key=str(i).encode(), value={
        "trip_id": 10_000_000 + i, "event": "completed",
        "city": random.choice(cities), "vehicle_id": f"SC-{random.randint(1, 5000)}",
        "rider_id": random.randint(1, 2_000_000),
        "start_time": datetime.datetime.utcnow().isoformat(timespec="milliseconds") + "Z",
        "duration_s": random.randint(120, 1800), "fare": round(random.uniform(1, 20), 2)})
producer.flush()

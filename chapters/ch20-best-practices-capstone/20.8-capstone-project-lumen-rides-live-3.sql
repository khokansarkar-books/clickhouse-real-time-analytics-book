-- Mastering ClickHouse, Chapter 20: Section 20.8 (Milestone 2: Ingestion)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

CREATE TABLE lumen.trip_events_queue
(trip_id UInt64, rider_id UInt32, city String, event_type String, event_time DateTime, fare Decimal(10, 2))
ENGINE = Kafka
SETTINGS kafka_broker_list = 'redpanda:9092', kafka_topic_list = 'trip_events',
         kafka_group_name = 'clickhouse_trips', kafka_format = 'JSONEachRow';

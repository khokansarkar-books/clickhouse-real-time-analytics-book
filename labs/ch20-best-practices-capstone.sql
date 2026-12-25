-- Chapter 20: Best Practices and Capstone
-- Runnable version of the chapter's listings, in book order. Run: python run_all.py 20
-- The capstone (Section 20.8) runs on Docker Compose with Redpanda: see
-- chapters/ch20-best-practices-capstone/20.8-capstone-project-lumen-rides-live-1.yaml
-- and the producer in 20.8-capstone-project-lumen-rides-live-2.py.
-- On chDB this checks that the Kafka queue table is valid.

-- Setup (not in the book): the lumen database.
CREATE DATABASE IF NOT EXISTS lumen;

-- chapters/ch20-best-practices-capstone/20.8-capstone-project-lumen-rides-live-1.yaml is a yaml listing: see that file.

-- chapters/ch20-best-practices-capstone/20.8-capstone-project-lumen-rides-live-2.py is a python listing: see that file.

-- >>> chapters/ch20-best-practices-capstone/20.8-capstone-project-lumen-rides-live-3.sql
CREATE TABLE lumen.trip_events_queue
(trip_id UInt64, rider_id UInt32, city String, event_type String, event_time DateTime, fare Decimal(10, 2))
ENGINE = Kafka
SETTINGS kafka_broker_list = 'redpanda:9092', kafka_topic_list = 'trip_events',
         kafka_group_name = 'clickhouse_trips', kafka_format = 'JSONEachRow';

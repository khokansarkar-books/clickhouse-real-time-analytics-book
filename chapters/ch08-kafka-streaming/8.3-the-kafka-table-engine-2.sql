-- Mastering ClickHouse, Chapter 8: Section 8.3
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

CREATE TABLE trip_events_queue
(
    trip_id     UInt64,
    event       LowCardinality(String),
    city        LowCardinality(String),
    vehicle_id  String,
    rider_id    UInt32,
    start_time  DateTime64(3, 'UTC'),
    duration_s  UInt32,
    fare        Decimal(10, 2)
)
ENGINE = Kafka
SETTINGS
    kafka_broker_list    = 'kafka-1:9092,kafka-2:9092',
    kafka_topic_list     = 'trip-events',
    kafka_group_name     = 'clickhouse-trips',
    kafka_format         = 'JSONEachRow',
    kafka_num_consumers  = 3;

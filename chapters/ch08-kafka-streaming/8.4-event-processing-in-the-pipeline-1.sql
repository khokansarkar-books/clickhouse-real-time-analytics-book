-- Mastering ClickHouse, Chapter 8: Section 8.4 (Parsing raw messages)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

CREATE TABLE app_events_queue (raw String)
ENGINE = Kafka
SETTINGS kafka_broker_list = 'kafka-1:9092', kafka_topic_list = 'app-events',
         kafka_group_name = 'clickhouse-app-events', kafka_format = 'JSONAsString';

CREATE MATERIALIZED VIEW app_events_mv TO app_events AS
SELECT
    parseDateTime64BestEffort(JSONExtractString(raw, 'ts'), 3) AS event_time,
    JSONExtractString(raw, 'type')                              AS event_type,
    raw::JSON                                                    AS payload
FROM app_events_queue;

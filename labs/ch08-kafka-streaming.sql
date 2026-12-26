-- Chapter 8: Real-Time Streaming with Apache Kafka
-- Runnable version of the chapter's listings, in book order. Run: python run_all.py 8
--
-- On chDB this creates every Kafka table and materialized view (checking that the definitions are
-- valid) without a broker. The lab's data steps need Kafka: start docker/ with the kafka profile
-- (docker compose --profile kafka up -d), produce events with labs/ch08_produce_trips.py, then run
-- the @server blocks against your server.

-- Setup (not in the book): the target tables from earlier chapters, and two tables the chapter uses
-- without showing their definitions: kafka_errors (dead-letter table) and riders_cdc_queue.
CREATE TABLE trips
(
    trip_id UInt64, rider_id UInt32, rider_plan LowCardinality(String), city LowCardinality(String),
    vehicle_id String, vehicle_model LowCardinality(String), start_time DateTime,
    duration_s UInt32, fare Decimal(10, 2)
)
ENGINE = MergeTree ORDER BY (city, toStartOfDay(start_time), vehicle_model, start_time);
CREATE TABLE city_hourly_revenue
(
    city LowCardinality(String), hour DateTime, trips UInt64, revenue Decimal(18, 2), minutes UInt64
)
ENGINE = SummingMergeTree((trips, revenue, minutes)) ORDER BY (city, hour);
CREATE TABLE city_daily_stats
(
    city LowCardinality(String), day Date,
    riders AggregateFunction(uniq, UInt32), avg_duration AggregateFunction(avg, UInt32),
    p95_fare AggregateFunction(quantile(0.95), Decimal(10, 2)), trips SimpleAggregateFunction(sum, UInt64)
)
ENGINE = AggregatingMergeTree ORDER BY (city, day);
CREATE TABLE app_events (event_time DateTime64(3), event_type LowCardinality(String), payload JSON)
ENGINE = MergeTree ORDER BY (event_type, event_time);
CREATE TABLE vehicles (vehicle_id String, model LowCardinality(String)) ENGINE = MergeTree ORDER BY vehicle_id;
CREATE DICTIONARY vehicles_dict (vehicle_id String, model String DEFAULT '')
PRIMARY KEY vehicle_id SOURCE(CLICKHOUSE(TABLE 'vehicles')) LAYOUT(COMPLEX_KEY_HASHED()) LIFETIME(3600);
CREATE TABLE riders
(
    rider_id UInt32, plan LowCardinality(String), home_city LowCardinality(String),
    version UInt64, is_deleted UInt8
)
ENGINE = ReplacingMergeTree(version, is_deleted) ORDER BY rider_id;
CREATE DICTIONARY riders_dict (rider_id UInt64, plan String DEFAULT '')
PRIMARY KEY rider_id SOURCE(CLICKHOUSE(TABLE 'riders')) LAYOUT(HASHED()) LIFETIME(3600);
CREATE TABLE kafka_errors
(
    seen_at DateTime, topic LowCardinality(String), partition UInt64, offset UInt64,
    raw String, error String
)
ENGINE = MergeTree ORDER BY seen_at;
CREATE TABLE riders_cdc_queue
(
    before Tuple(rider_id UInt32, plan String, home_city String),
    after  Tuple(rider_id UInt32, plan String, home_city String),
    op String, ts_ms UInt64, source Tuple(lsn UInt64)
)
ENGINE = Kafka
SETTINGS kafka_broker_list = 'kafka-1:9092', kafka_topic_list = 'lumen.public.riders',
         kafka_group_name = 'clickhouse-riders-cdc', kafka_format = 'JSONEachRow';

-- chapters/ch08-kafka-streaming/8.3-the-kafka-table-engine-1.json is a json listing: see that file.

-- >>> chapters/ch08-kafka-streaming/8.3-the-kafka-table-engine-2.sql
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
    kafka_num_consumers  = 3,
    kafka_handle_error_mode = 'stream';  -- added here for Section 8.4's dead-letter view (see the book)

-- >>> chapters/ch08-kafka-streaming/8.3-the-kafka-table-engine-3.sql
CREATE MATERIALIZED VIEW trip_events_mv TO trips AS
SELECT trip_id, rider_id, city, vehicle_id,
       toDateTime(start_time) AS start_time, duration_s, fare
FROM trip_events_queue
WHERE event = 'completed';

-- >>> chapters/ch08-kafka-streaming/8.4-event-processing-in-the-pipeline-1.sql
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

-- >>> chapters/ch08-kafka-streaming/8.4-event-processing-in-the-pipeline-2.sql
CREATE MATERIALIZED VIEW trip_events_enriched_mv TO trips AS
SELECT
    trip_id, rider_id, city, vehicle_id,
    dictGet('vehicles_dict', 'model', vehicle_id) AS vehicle_model,
    dictGet('riders_dict',   'plan',  rider_id)   AS rider_plan,
    toDateTime(start_time) AS start_time, duration_s, fare
FROM trip_events_queue
WHERE event = 'completed' AND fare >= 0;

-- >>> chapters/ch08-kafka-streaming/8.4-event-processing-in-the-pipeline-3.sql
-- @skip  Fragment: the column list is elided (it is the trip_events_mv query from Section 8.3).
-- Raw trips
CREATE MATERIALIZED VIEW mv_trips_raw TO trips AS SELECT ... FROM trip_events_queue;

-- Hourly revenue (SummingMergeTree, Chapter 5)
CREATE MATERIALIZED VIEW mv_city_hourly TO city_hourly_revenue AS
SELECT city, toStartOfHour(start_time) AS hour, count() AS trips,
       sum(fare) AS revenue, sum(duration_s) / 60 AS minutes
FROM trip_events_queue WHERE event = 'completed'
GROUP BY city, hour;

-- Daily rider statistics (AggregatingMergeTree, Chapter 5)
-- The book elides the other state columns; here they are filled in from Section 5.5.
CREATE MATERIALIZED VIEW mv_city_daily TO city_daily_stats AS
SELECT city, toDate(start_time) AS day, uniqState(rider_id) AS riders,
       avgState(duration_s) AS avg_duration, quantileState(0.95)(fare) AS p95_fare, count() AS trips
FROM trip_events_queue WHERE event = 'completed'
GROUP BY city, day;

-- >>> chapters/ch08-kafka-streaming/8.4-event-processing-in-the-pipeline-4.sql
CREATE MATERIALIZED VIEW trip_events_errors_mv TO kafka_errors AS
SELECT now() AS seen_at, _topic AS topic, _partition AS partition,
       _offset AS offset, _raw_message AS raw, _error AS error
FROM trip_events_queue
WHERE length(_error) > 0;

-- chapters/ch08-kafka-streaming/8.5-streaming-cdc-through-kafka-1.json is a json listing: see that file.

-- >>> chapters/ch08-kafka-streaming/8.5-streaming-cdc-through-kafka-2.sql
CREATE MATERIALIZED VIEW riders_cdc_mv TO riders AS
SELECT
    if(op = 'd', before.rider_id, after.rider_id)  AS rider_id,
    after.plan                                     AS plan,
    after.home_city                                AS home_city,
    source.lsn                                     AS version,
    op = 'd'                                       AS is_deleted
FROM riders_cdc_queue;

-- >>> chapters/ch08-kafka-streaming/8.7-fault-tolerance-scaling-and-monitoring-1.sql
DETACH TABLE trip_events_queue;     -- stop consuming; offsets stay committed
DROP VIEW trip_events_mv;
-- CORRECTION (in the book since 26 December 2026; see ERRATA.md): a view cannot be created over a detached table, so as printed the
-- CREATE fails. Attach the queue first; with no view attached it still reads nothing.
-- The new logic is elided in the book; here the Section 8.3 view is recreated, skipping broken rows.
-- @expect-error UNKNOWN_TABLE
CREATE MATERIALIZED VIEW trip_events_mv TO trips AS
SELECT trip_id, rider_id, city, vehicle_id, toDateTime(start_time) AS start_time, duration_s, fare
FROM trip_events_queue WHERE event = 'completed' AND length(_error) = 0;
ATTACH TABLE trip_events_queue;
CREATE MATERIALIZED VIEW trip_events_mv TO trips AS          -- reading resumes from the last committed offset
SELECT trip_id, rider_id, city, vehicle_id, toDateTime(start_time) AS start_time, duration_s, fare
FROM trip_events_queue WHERE event = 'completed' AND length(_error) = 0;

-- >>> chapters/ch08-kafka-streaming/8.7-fault-tolerance-scaling-and-monitoring-2.sql
-- @server  (needs a running Kafka broker and data from labs/ch08_produce_trips.py)
SELECT database, table, consumer_id, assignments.partition_id, assignments.current_offset,
       num_messages_read, last_poll_time, exceptions.text
FROM system.kafka_consumers
FORMAT Vertical;

-- chapters/ch08-kafka-streaming/lab-01.yaml is a yaml listing: see that file.

-- chapters/ch08-kafka-streaming/lab-02.sh is a bash listing: see that file.

-- chapters/ch08-kafka-streaming/lab-03.py is a python listing: see that file.

-- >>> chapters/ch08-kafka-streaming/lab-04.sql
SELECT count(), max(start_time) FROM trips WHERE trip_id >= 10000000;
SELECT city, sum(trips), sum(revenue) FROM city_hourly_revenue GROUP BY city;
-- @end

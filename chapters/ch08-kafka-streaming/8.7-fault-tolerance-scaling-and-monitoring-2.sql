-- Mastering ClickHouse, Chapter 8: Section 8.7 (Monitoring)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT database, table, consumer_id, assignments.partition_id, assignments.current_offset,
       num_messages_read, last_poll_time, exceptions.text
FROM system.kafka_consumers
FORMAT Vertical;

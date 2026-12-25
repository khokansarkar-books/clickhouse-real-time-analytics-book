-- Mastering ClickHouse, Chapter 16: Lab: Observe ClickHouse, then observe Lumen Rides with ClickStack (Part A: Diagnose ClickHouse with system tables)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

CREATE TABLE lumen.events_bad (ts DateTime, city String, v UInt32)
ENGINE = MergeTree PARTITION BY toStartOfHour(ts) ORDER BY ts;

-- run this about 200 times from a shell loop, with async inserts off
INSERT INTO lumen.events_bad SETTINGS async_insert = 0
SELECT now() - toIntervalHour(rand() % 48), 'Paris', rand() FROM numbers(10);

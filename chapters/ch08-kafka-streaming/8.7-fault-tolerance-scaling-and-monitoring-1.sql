-- Mastering ClickHouse, Chapter 8: Section 8.7 (Pausing and changing a pipeline)
-- Partly a fragment: the new view logic is elided ( ... ).
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

DETACH TABLE trip_events_queue;     -- stop consuming; offsets stay committed
DROP VIEW trip_events_mv;
ATTACH TABLE trip_events_queue;     -- no view attached yet, so nothing is read
CREATE MATERIALIZED VIEW trip_events_mv TO trips AS SELECT ...;   -- new logic; resumes from the last committed offset

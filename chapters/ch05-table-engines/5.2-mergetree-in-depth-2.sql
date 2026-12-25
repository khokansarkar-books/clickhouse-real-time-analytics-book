-- Mastering ClickHouse, Chapter 5: Section 5.2 (TTL: managing data over time)
-- Fragment: TTL clauses that go inside a CREATE TABLE.
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

-- Delete rows after 90 days
TTL toDateTime(ts) + INTERVAL 90 DAY DELETE

-- Move data older than 30 days to a cheaper disk
TTL toDateTime(ts) + INTERVAL 30 DAY TO VOLUME 'cold'

-- Recompress older data with a stronger codec
TTL toDateTime(ts) + INTERVAL 7 DAY RECOMPRESS CODEC(ZSTD(9))

-- Clear one column after a period, keep the row
lat Float64 TTL toDateTime(ts) + INTERVAL 30 DAY

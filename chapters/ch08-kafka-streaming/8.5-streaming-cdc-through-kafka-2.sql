-- Mastering ClickHouse, Chapter 8: Section 8.5
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

CREATE MATERIALIZED VIEW riders_cdc_mv TO riders AS
SELECT
    if(op = 'd', before.rider_id, after.rider_id)  AS rider_id,
    after.plan                                     AS plan,
    after.home_city                                AS home_city,
    source.lsn                                     AS version,
    op = 'd'                                       AS is_deleted
FROM riders_cdc_queue;

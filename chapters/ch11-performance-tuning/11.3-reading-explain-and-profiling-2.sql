-- Mastering ClickHouse, Chapter 11: Section 11.3 (Step 3: Where does the time actually go?)
-- Contains a placeholder: replace '<the query id>'.
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT
    query_duration_ms,
    read_rows, formatReadableSize(read_bytes) AS read,
    formatReadableSize(memory_usage) AS memory,
    ProfileEvents['SelectedMarks']               AS marks,
    ProfileEvents['RealTimeMicroseconds'] / 1e6  AS real_s,
    ProfileEvents['UserTimeMicroseconds'] / 1e6  AS cpu_s,
    ProfileEvents['OSReadBytes']                 AS disk_read_bytes,
    ProfileEvents['ReadBufferFromS3Bytes']       AS s3_read_bytes
FROM system.query_log
WHERE query_id = '<the query id>' AND type = 'QueryFinish';

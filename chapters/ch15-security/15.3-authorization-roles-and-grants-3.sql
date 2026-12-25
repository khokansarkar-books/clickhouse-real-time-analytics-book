-- Mastering ClickHouse, Chapter 15: Section 15.3 (Settings profiles and quotas)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

CREATE SETTINGS PROFILE analyst_limits
    SETTINGS max_execution_time = 120 MAX 600,
             max_memory_usage = 20000000000 READONLY
    TO analyst;

CREATE QUOTA analyst_quota
    FOR INTERVAL 1 hour MAX queries = 2000, read_rows = 50000000000
    TO analyst;

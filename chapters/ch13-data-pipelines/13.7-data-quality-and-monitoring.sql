-- Mastering ClickHouse, Chapter 13: Section 13.7 (Pipeline checks)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT database, view, status, last_success_time, exception
FROM system.view_refreshes
WHERE exception != '' OR last_success_time < now() - INTERVAL 1 HOUR;

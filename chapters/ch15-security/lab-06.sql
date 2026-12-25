-- Mastering ClickHouse, Chapter 15: Lab: Secure the Lumen Rides warehouse
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SYSTEM FLUSH LOGS;

SELECT event_time, user, type, exception_code, query
FROM system.query_log
WHERE query ILIKE '%lumen.riders%' AND event_date = today()
ORDER BY event_time;

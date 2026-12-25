-- Mastering ClickHouse, Chapter 16: Section 16.6
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

-- every log line from the last day that mentions both tokens
SELECT ts, service, message
FROM lumen.app_logs
WHERE hasAllTokens(message, ['unlock', 'timeout'])
  AND ts >= now() - INTERVAL 1 DAY
ORDER BY ts DESC
LIMIT 100;

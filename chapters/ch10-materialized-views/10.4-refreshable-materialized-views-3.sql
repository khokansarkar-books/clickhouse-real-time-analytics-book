-- Mastering ClickHouse, Chapter 10: Section 10.4 (Monitoring)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SYSTEM REFRESH VIEW top_riders_mv;
SYSTEM STOP VIEW top_riders_mv;
SYSTEM START VIEW top_riders_mv;

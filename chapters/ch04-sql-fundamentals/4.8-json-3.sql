-- Mastering ClickHouse, Chapter 4: Section 4.8
-- Fragment: a column definition, not a complete statement.
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

payload JSON(rider.id UInt32, battery UInt8, SKIP debug)

-- Mastering ClickHouse, Chapter 7: Section 7.9 (How it works)
-- Fragment: the VALUES are elided ( ... ).
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

INSERT INTO trips SETTINGS insert_deduplication_token = 'batch-2026-12-11-000184'
VALUES (...);

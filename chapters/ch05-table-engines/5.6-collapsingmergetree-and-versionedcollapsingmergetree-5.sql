-- Mastering ClickHouse, Chapter 5: Section 5.6 (The ordering problem and VersionedCollapsingMergeTree)
-- Fragment: only the ENGINE clause of a table.
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

ENGINE = VersionedCollapsingMergeTree(sign, version)

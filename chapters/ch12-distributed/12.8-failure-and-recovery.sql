-- Mastering ClickHouse, Chapter 12: Section 12.8 (Replication is not a backup)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

BACKUP TABLE lumen.trips_local ON CLUSTER lumen_cluster
TO S3('https://lumen-backups.s3.amazonaws.com/trips/2026-12-12/', '<key>', '<secret>');

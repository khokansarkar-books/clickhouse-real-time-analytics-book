-- Mastering ClickHouse, Chapter 7: Hands-on lab: compare ingestion methods
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

INSERT INTO FUNCTION file('telemetry.parquet') SELECT * FROM tel_batch;
DESCRIBE file('telemetry.parquet');

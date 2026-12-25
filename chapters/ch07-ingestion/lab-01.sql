-- Mastering ClickHouse, Chapter 7: Hands-on lab: compare ingestion methods
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

CREATE TABLE tel_single AS vehicle_telemetry;
CREATE TABLE tel_async  AS vehicle_telemetry;
CREATE TABLE tel_batch  AS vehicle_telemetry;

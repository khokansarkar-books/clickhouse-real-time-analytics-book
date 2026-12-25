-- Mastering ClickHouse, Chapter 18: Section 18.2
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

CREATE DATABASE lumen_lake
ENGINE = DataLakeCatalog('https://glue.eu-west-1.amazonaws.com')
SETTINGS catalog_type = 'glue', region = 'eu-west-1',
         aws_access_key_id = '<key>', aws_secret_access_key = '<secret>';

SHOW TABLES FROM lumen_lake;
SELECT count() FROM lumen_lake.`analytics.trips`;

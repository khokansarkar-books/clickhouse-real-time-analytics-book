-- Chapter 18: The Lakehouse
-- Runnable version of the chapter's lab. Run: python run_all.py 18
-- Steps 1, 2 and 6 read the public datasets in the ClickHouse documentation bucket, so they need
-- internet access (add --offline to skip them). The Section 18.2 to 18.4 listings use Lumen Rides'
-- own bucket and AWS Glue, so they are reference listings in chapters/ch18-lakehouse/.

-- Step 1: query a public Delta Lake table
-- @online
-- >>> chapters/ch18-lakehouse/lab-01.sql
SELECT count()
FROM deltaLake('https://datasets-documentation.s3.amazonaws.com/lake_formats/delta_lake/');

DESCRIBE deltaLake('https://datasets-documentation.s3.amazonaws.com/lake_formats/delta_lake/');

-- Step 2: the same data as Iceberg
-- >>> chapters/ch18-lakehouse/lab-02.sql
SELECT count()
FROM icebergS3('https://datasets-documentation.s3.amazonaws.com/lake_formats/iceberg/');
-- @end

-- Step 3: your own Iceberg table on local disk
-- >>> chapters/ch18-lakehouse/lab-03.sql
SET allow_insert_into_iceberg = 1;
DROP TABLE IF EXISTS default.city_daily_lake;
-- CORRECTION (in the book since 26 December 2026; see ERRATA.md): Iceberg has no unsigned 64-bit integer, so ClickHouse refuses a
-- UInt64 column in an Iceberg table. Use Int64 for trips.
-- On a server, the table goes in the server's user_files folder, as printed:
-- @server
CREATE TABLE default.city_daily_lake
(city String, day Date, trips Int64, revenue Decimal(18, 2))
ENGINE = IcebergLocal('/var/lib/clickhouse/user_files/lake/city_daily/');
-- @chdb   (chDB writes it under labs/data/ instead)
CREATE TABLE default.city_daily_lake
(city String, day Date, trips Int64, revenue Decimal(18, 2))
ENGINE = IcebergLocal('lake/city_daily/');
-- @end

INSERT INTO default.city_daily_lake VALUES
    ('Paris', '2026-12-10', 41200, 286400.50), ('Berlin', '2026-12-10', 38900, 251800.00);

-- Step 4 lists the folder from a shell: ls -R /var/lib/clickhouse/user_files/lake/city_daily/
-- (with chDB: labs/data/lake/city_daily/)

-- Step 5: change it and travel in time. Note the time first:
-- @set noted_ms
SELECT toUnixTimestamp64Milli(now64());

-- >>> chapters/ch18-lakehouse/lab-04.sql
INSERT INTO default.city_daily_lake VALUES
    ('Paris', '2026-12-11', 43050, 299100.00), ('Berlin', '2026-12-11', 40020, 262300.25);

DELETE FROM default.city_daily_lake WHERE city = 'Berlin' AND day = '2026-12-10';

-- @expect Paris
SELECT * FROM default.city_daily_lake ORDER BY day, city;

-- The book's <the value you noted> is filled in here from the query above:
-- @expect 2026-12-10
SELECT day, city FROM default.city_daily_lake ORDER BY day, city
SETTINGS iceberg_timestamp_ms = {{noted_ms}};
-- @expect 2
SELECT count() FROM default.city_daily_lake
SETTINGS iceberg_timestamp_ms = {{noted_ms}};

-- Step 6: accelerate. Copy the public Delta dataset into MergeTree and compare.
-- @online
CREATE TABLE default.delta_copy ENGINE = MergeTree ORDER BY tuple() AS
SELECT * FROM deltaLake('https://datasets-documentation.s3.amazonaws.com/lake_formats/delta_lake/');
SELECT count() FROM default.delta_copy;
-- @end

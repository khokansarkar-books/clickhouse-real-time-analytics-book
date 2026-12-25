-- Chapter 3: Installation and Development Environment
-- Runnable version of the chapter's listings, in book order. Run: python run_all.py 3

-- chapters/ch03-installation/3.2-installing-clickhouse-locally-1.sh is a bash listing: see that file.

-- chapters/ch03-installation/3.2-installing-clickhouse-locally-2.sh is a bash listing: see that file.

-- chapters/ch03-installation/3.2-installing-clickhouse-locally-3.sh is a bash listing: see that file.

-- chapters/ch03-installation/3.2-installing-clickhouse-locally-4.sh is a bash listing: see that file.

-- chapters/ch03-installation/3.2-installing-clickhouse-locally-5.yaml is a yaml listing: see that file.

-- chapters/ch03-installation/3.3-running-clickhouse-in-docker-1.sh is a bash listing: see that file.

-- chapters/ch03-installation/3.3-running-clickhouse-in-docker-2.sh is a bash listing: see that file.

-- chapters/ch03-installation/3.3-running-clickhouse-in-docker-3.yaml is a yaml listing: see that file.

-- chapters/ch03-installation/3.3-running-clickhouse-in-docker-4.sh is a bash listing: see that file.

-- chapters/ch03-installation/3.4-clickhouse-cloud.sh is a bash listing: see that file.

-- chapters/ch03-installation/3.5-clickhouse-client-and-clickhousectl.sh is a bash listing: see that file.

-- chapters/ch03-installation/3.7-connecting-from-python-and-other-1.sh is a bash listing: see that file.

-- chapters/ch03-installation/3.7-connecting-from-python-and-other-2.py is a python listing: see that file.

-- chapters/ch03-installation/3.7-connecting-from-python-and-other-3.py is a python listing: see that file.

-- chapters/ch03-installation/3.7-connecting-from-python-and-other-4.py is a python listing: see that file.

-- chapters/ch03-installation/3.7-connecting-from-python-and-other-5.py is a python listing: see that file.

-- >>> chapters/ch03-installation/3.8-sample-datasets.sql
SELECT *
FROM generateRandom('rider_id UInt32, signup_date Date, home_city LowCardinality(String)', 42)
LIMIT 1000;

-- Hands-on lab, Steps 3 and 4: create the trips table in the lumen database and load 10 million trips.
-- (Steps 1, 2 and 6 use Docker and the browser: see docker/ in this repository.
--  Step 5 is labs/ch03_first_query.py.)
CREATE DATABASE IF NOT EXISTS lumen;
CREATE TABLE lumen.trips
(
    trip_id     UInt64,
    city        LowCardinality(String),
    vehicle_id  String,
    start_time  DateTime,
    duration_s  UInt32,
    fare        Decimal(10, 2)
)
ENGINE = MergeTree
PARTITION BY toYYYYMM(start_time)
ORDER BY (city, start_time);

INSERT INTO lumen.trips
SELECT
    number AS trip_id,
    ['Pune','Berlin','Austin','Lisbon','Seoul'][number % 5 + 1] AS city,
    concat('SC-', toString(number % 50000)) AS vehicle_id,
    toDateTime('2026-10-01 00:00:00') + (number % (92 * 86400)) AS start_time,
    120 + (number * 7919) % 1800 AS duration_s,
    round(1 + ((number * 104729) % 2000) / 100, 2) AS fare
FROM numbers(10000000);

-- The query that Step 5 runs from Python
SELECT city, count() AS trips, round(avg(duration_s) / 60, 1) AS avg_minutes
FROM lumen.trips GROUP BY city ORDER BY trips DESC;


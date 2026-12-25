-- Chapter 1: Introduction to ClickHouse and Modern Analytics
-- Runnable version of the chapter's listings, in book order. Run: python run_all.py 1

-- Setup (not in the book): the trips sample data.
-- @include common/trips.sql

-- >>> chapters/ch01-introduction/1.2-oltp-vs-olap-1.sql
-- @skip  An OLTP-style update, shown in the book to contrast with OLAP; it is not run here.
UPDATE vehicles
SET status = 'in_use', rider_id = 81734
WHERE vehicle_id = 'SC-20931';

-- >>> chapters/ch01-introduction/1.2-oltp-vs-olap-2.sql
SELECT city,
       toStartOfHour(start_time) AS hour,
       count() AS trips,
       avg(duration_s) AS avg_duration
FROM trips
WHERE start_time >= now() - INTERVAL 7 DAY
GROUP BY city, hour
ORDER BY city, hour;

-- Hands-on lab. In the book these run with ./clickhouse local (chapters/ch01-introduction/lab-01.sh to lab-03.sh).
-- Here are the same queries, so you can run them without downloading the binary.
-- >>> chapters/ch01-introduction/lab-02.sh
SELECT
    ['Pune','Berlin','Austin','Lisbon'][number % 4 + 1] AS city,
    count() AS trips,
    round(avg(number % 1800 + 120)) AS avg_duration_s
FROM numbers(100000000)
GROUP BY city
ORDER BY trips DESC;

-- >>> chapters/ch01-introduction/lab-03.sh
-- The book creates trips.csv with printf; labs/data/trips.csv holds the same three rows.
SELECT city, avg(duration_s) FROM file('trips.csv') GROUP BY city;


-- Mastering ClickHouse, Chapter 4: Section 4.3 (INSERT)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

-- Explicit values
INSERT INTO riders (rider_id, name, email, home_city, plan, signup_date)
VALUES (1, 'Asha Rao', 'asha@example.com', 'Pune', 'monthly', '2026-03-14'),
       (2, 'Jonas Weber', 'jonas@example.com', 'Berlin', 'annual', '2026-05-02');

-- From another query
INSERT INTO pune_trips SELECT * FROM trips WHERE city = 'Pune';

-- From a file or object storage, reading the format automatically
INSERT INTO trips SELECT * FROM file('trips_2026_12.parquet');
INSERT INTO trips SELECT * FROM s3('https://bucket.s3.amazonaws.com/trips/*.parquet');

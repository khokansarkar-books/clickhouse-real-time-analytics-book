-- Mastering ClickHouse, Chapter 12: Lab: Build a 2-shard, 2-replica cluster for Lumen Rides
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

INSERT INTO lumen.trips
SELECT number, rand() % 2000000, ['Berlin','Paris','Austin','Lisbon'][number % 4 + 1],
       concat('V', toString(rand() % 50000)), ['S1','S2','E-bike'][number % 3 + 1],
       now() - toIntervalSecond(rand() % 7776000), 60 + rand() % 3600, round(1 + (rand() % 3000) / 100, 2)
FROM numbers(10000000)
SETTINGS distributed_foreground_insert = 1;

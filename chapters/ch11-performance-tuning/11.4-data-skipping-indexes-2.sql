-- Mastering ClickHouse, Chapter 11: Section 11.4 (Test before you build: hypothetical indexes)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

CREATE HYPOTHETICAL INDEX hyp_payment ON trips (payment_method)
TYPE set(10) GRANULARITY 1;

EXPLAIN WHATIF
SELECT count(), sum(fare)
FROM trips
WHERE payment_method = 'wallet' AND start_time >= today() - 30;

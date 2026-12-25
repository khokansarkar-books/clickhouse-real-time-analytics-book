-- Mastering ClickHouse, Chapter 9: Section 9.2 (Sampling)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT city, count() * 10 AS est_trips
FROM trips_sampled SAMPLE 0.1
GROUP BY city;

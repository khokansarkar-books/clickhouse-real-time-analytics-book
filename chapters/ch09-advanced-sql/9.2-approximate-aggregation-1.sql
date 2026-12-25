-- Mastering ClickHouse, Chapter 9: Section 9.2 (Quantiles)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT
    city,
    quantiles(0.5, 0.9, 0.99)(duration_s)        AS p50_p90_p99,
    quantileTDigest(0.95)(fare)                  AS p95_fare,
    quantileExact(0.95)(fare)                    AS p95_fare_exact
FROM trips
WHERE start_time >= today() - 30
GROUP BY city;

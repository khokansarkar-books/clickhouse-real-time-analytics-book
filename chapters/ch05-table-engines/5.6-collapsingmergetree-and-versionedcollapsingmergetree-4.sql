-- Mastering ClickHouse, Chapter 5: Section 5.6 (Querying collapsing tables)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT city,
       sum(distance_m * sign) AS total_distance_m,
       sum(fare * sign)       AS total_fare,
       sum(sign)              AS rides_in_progress
FROM ride_progress
GROUP BY city
HAVING sum(sign) > 0;

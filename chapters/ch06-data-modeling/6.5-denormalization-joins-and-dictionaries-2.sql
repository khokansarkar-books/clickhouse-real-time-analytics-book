-- Mastering ClickHouse, Chapter 6: Section 6.5 (Option 3: a dictionary lookup)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT dictGet('riders_dict', 'plan', rider_id) AS plan, count(), sum(fare)
FROM trips
GROUP BY plan;

-- Mastering ClickHouse, Chapter 17: Section 17.2
-- Fragment: the query vector is elided ([0.012, -0.031, ...]).
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

WITH [0.012, -0.031, ...] AS q          -- embedding of the search text
SELECT feedback_id, text, cosineDistance(embedding, q) AS d
FROM lumen.feedback
WHERE city = 'Paris'
ORDER BY d ASC
LIMIT 10;

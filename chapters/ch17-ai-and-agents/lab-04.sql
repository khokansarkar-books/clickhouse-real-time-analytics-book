-- Mastering ClickHouse, Chapter 17: Lab: Semantic search and an agent for Lumen Rides feedback
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

WITH aiEmbed('ran out of power during my trip', 'nomic-embed-text') AS q
SELECT text, round(cosineDistance(embedding, q), 3) AS d
FROM lumen.feedback
ORDER BY d
LIMIT 5;

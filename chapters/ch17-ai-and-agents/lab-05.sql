-- Mastering ClickHouse, Chapter 17: Lab: Semantic search and an agent for Lumen Rides feedback
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT aiClassify(text, ['battery', 'billing', 'app', 'safety', 'praise', 'other']) AS topic,
       count() AS n
FROM (SELECT text FROM lumen.feedback LIMIT 80)
GROUP BY topic
ORDER BY n DESC;

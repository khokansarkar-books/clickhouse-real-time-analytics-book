-- Mastering ClickHouse, Chapter 17: Lab: Semantic search and an agent for Lumen Rides feedback
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

CREATE TABLE lumen.feedback_emb AS lumen.feedback;
INSERT INTO lumen.feedback_emb
SELECT feedback_id, rider_id, city, created_at, text, aiEmbed(text, 'nomic-embed-text')
FROM lumen.feedback
SETTINGS ai_function_max_api_calls_per_query = 5000;
EXCHANGE TABLES lumen.feedback AND lumen.feedback_emb;
DROP TABLE lumen.feedback_emb;

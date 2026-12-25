-- Mastering ClickHouse, Chapter 17: Lab: Semantic search and an agent for Lumen Rides feedback
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

ALTER TABLE lumen.feedback
    UPDATE embedding = aiEmbed(text, 'nomic-embed-text') WHERE 1
    SETTINGS mutations_sync = 2, ai_function_max_api_calls_per_query = 5000;

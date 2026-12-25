-- Mastering ClickHouse, Chapter 17: Lab: Semantic search and an agent for Lumen Rides feedback
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

CREATE NAMED COLLECTION ai_text AS
    provider = 'openai', endpoint = 'http://host.docker.internal:11434/v1/chat/completions',
    model = 'llama3.2', api_key = 'ollama';

CREATE NAMED COLLECTION ai_embed AS
    provider = 'openai', endpoint = 'http://host.docker.internal:11434/v1/embeddings',
    api_key = 'ollama';

SET ai_function_text_default_credentials = 'ai_text',
    ai_function_embedding_default_credentials = 'ai_embed';

SELECT length(aiEmbed('battery died mid-ride', 'nomic-embed-text')) AS dims;

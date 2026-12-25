-- Mastering ClickHouse, Chapter 17: Section 17.5
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

CREATE NAMED COLLECTION ai_text AS
    provider = 'openai',
    endpoint = 'https://api.openai.com/v1/chat/completions',
    model = 'gpt-4o-mini',
    api_key = 'sk-...';

CREATE NAMED COLLECTION ai_embed AS
    provider = 'openai',
    endpoint = 'https://api.openai.com/v1/embeddings',
    api_key = 'sk-...';

SET ai_function_text_default_credentials = 'ai_text',
    ai_function_embedding_default_credentials = 'ai_embed';

SELECT feedback_id, aiClassify(text, ['battery', 'app', 'billing', 'safety', 'other']) AS topic
FROM lumen.feedback
WHERE created_at >= today()
LIMIT 100;

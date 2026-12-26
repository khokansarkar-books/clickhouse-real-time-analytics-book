-- Chapter 17: AI and Agentic Applications
-- Runnable version of the chapter's lab. Run: python run_all.py 17
-- The AI functions call a model, so most of the lab needs a ClickHouse server (26.8 or later) and
-- Ollama, as the book describes (ollama pull nomic-embed-text; ollama pull llama3.2). On chDB only
-- the tables and data are created. Against your server:
--   python run_all.py 17 --server http://localhost:8123 --user lumen --password lumen_dev_password

-- Setup (not in the book): the lumen database, and a clean state so the lab can be run again.
CREATE DATABASE IF NOT EXISTS lumen;
DROP TABLE IF EXISTS lumen.feedback;
DROP TABLE IF EXISTS lumen.feedback_q;

-- Step 1: point the AI functions at Ollama
-- @server
DROP NAMED COLLECTION IF EXISTS ai_text;
DROP NAMED COLLECTION IF EXISTS ai_embed;
DROP USER IF EXISTS agent;
DROP SETTINGS PROFILE IF EXISTS agent_limits;
-- >>> chapters/ch17-ai-and-agents/lab-01.sql
CREATE NAMED COLLECTION ai_text AS
    provider = 'openai', endpoint = 'http://host.docker.internal:11434/v1/chat/completions',
    model = 'llama3.2', api_key = 'ollama';

CREATE NAMED COLLECTION ai_embed AS
    provider = 'openai', endpoint = 'http://host.docker.internal:11434/v1/embeddings',
    api_key = 'ollama';

SET ai_function_text_default_credentials = 'ai_text',
    ai_function_embedding_default_credentials = 'ai_embed';

SELECT length(aiEmbed('battery died mid-ride', 'nomic-embed-text')) AS dims;
-- @end

-- Step 2: create and fill the feedback table
-- >>> chapters/ch17-ai-and-agents/17.2-embeddings-and-exact-vector-search-1.sql
CREATE TABLE lumen.feedback
(
    feedback_id UInt64,
    rider_id    UInt32,
    city        LowCardinality(String),
    created_at  DateTime,
    text        String,
    embedding   Array(Float32)
)
ENGINE = MergeTree
ORDER BY (city, created_at);

-- >>> chapters/ch17-ai-and-agents/lab-02.sql
INSERT INTO lumen.feedback (feedback_id, rider_id, city, created_at, text)
SELECT number, (number * 7919) % 2000000,
       ['Berlin', 'Paris', 'Austin', 'Lisbon'][number % 4 + 1],
       now() - toIntervalMinute(number * 17),
       [
         'The scooter battery died halfway through my ride',
         'I was charged twice for the same trip',
         'The app would not unlock the bike at the station',
         'Brakes felt weak going downhill, please check vehicle',
         'Great ride, smooth and quick, thank you',
         'Refund still not received after five days',
         'Map showed scooters nearby but none were there',
         'Helmet lock was broken on the e-bike'
       ][number % 8 + 1] || ' (ticket ' || toString(number) || ')'
FROM numbers(2000);
-- @expect 2000
SELECT count() FROM lumen.feedback;

-- Step 3: embed the messages
-- @server
-- CORRECTION (in the book since 26 December 2026; see ERRATA.md): ClickHouse refuses AI functions in mutations (ALTER TABLE ... UPDATE),
-- so as printed this fails. Build an embedded copy with INSERT ... SELECT and swap it in instead.
-- >>> chapters/ch17-ai-and-agents/lab-03.sql
-- @expect-error 48
ALTER TABLE lumen.feedback
    UPDATE embedding = aiEmbed(text, 'nomic-embed-text') WHERE 1
    SETTINGS mutations_sync = 2, ai_function_max_api_calls_per_query = 5000;
CREATE TABLE lumen.feedback_emb AS lumen.feedback;
INSERT INTO lumen.feedback_emb
SELECT feedback_id, rider_id, city, created_at, text, aiEmbed(text, 'nomic-embed-text')
FROM lumen.feedback
SETTINGS ai_function_max_api_calls_per_query = 5000;
EXCHANGE TABLES lumen.feedback AND lumen.feedback_emb;
DROP TABLE lumen.feedback_emb;

-- Step 4: search by meaning
-- >>> chapters/ch17-ai-and-agents/lab-04.sql
WITH aiEmbed('ran out of power during my trip', 'nomic-embed-text') AS q
SELECT text, round(cosineDistance(embedding, q), 3) AS d
FROM lumen.feedback
ORDER BY d
LIMIT 5;

-- Step 5: add an HNSW index and compare
-- >>> chapters/ch17-ai-and-agents/17.3-approximate-search-hnsw-indexes-1.sql
ALTER TABLE lumen.feedback
    ADD INDEX emb_idx embedding TYPE vector_similarity('hnsw', 'cosineDistance', 768);

ALTER TABLE lumen.feedback MATERIALIZE INDEX emb_idx SETTINGS mutations_sync = 2;
EXPLAIN indexes = 1
WITH aiEmbed('ran out of power during my trip', 'nomic-embed-text') AS q
SELECT text, round(cosineDistance(embedding, q), 3) AS d
FROM lumen.feedback
ORDER BY d
LIMIT 5;

-- Step 6: classify with a language model
-- >>> chapters/ch17-ai-and-agents/lab-05.sql
SELECT aiClassify(text, ['battery', 'billing', 'app', 'safety', 'praise', 'other']) AS topic,
       count() AS n
FROM (SELECT text FROM lumen.feedback LIMIT 80)
GROUP BY topic
ORDER BY n DESC;

-- Step 7: a safe user for an agent (Step 8 connects an MCP assistant: see the book)
-- >>> chapters/ch17-ai-and-agents/lab-06.sql
CREATE SETTINGS PROFILE agent_limits
    SETTINGS readonly = 2,
             max_execution_time = 30 MAX 60,
             max_result_rows = 10000 MAX 10000;

CREATE USER agent IDENTIFIED WITH sha256_password BY 'Agent-Lab-Passw0rd!'
    SETTINGS PROFILE agent_limits;
GRANT SELECT ON lumen.* TO agent;
-- @end

-- QBit storage (Section 17.3)
-- >>> chapters/ch17-ai-and-agents/17.3-approximate-search-hnsw-indexes-2.sql
CREATE TABLE lumen.feedback_q
(feedback_id UInt64, city LowCardinality(String), embedding QBit(Float32, 768))
ENGINE = MergeTree ORDER BY (city, feedback_id);

-- Not run here:
--   17.2-embeddings-and-exact-vector-search-2.sql and 17.4-hybrid-search.sql elide the query vector ([0.012, -0.031, ...]); Steps 4
--     and 5 above show the same search with aiEmbed(...) as the vector.
--   17.5-ai-functions-language-models-in.sql uses an OpenAI key; the lab uses the Ollama version.
--   17.7-features-for-machine-learning.sql reads lumen.rider_features_daily, which the book describes
--     but does not build.

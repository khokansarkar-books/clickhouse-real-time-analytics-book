-- Mastering ClickHouse, Chapter 17: Section 17.3 (HNSW vector indexes)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

ALTER TABLE lumen.feedback
    ADD INDEX emb_idx embedding TYPE vector_similarity('hnsw', 'cosineDistance', 768);

ALTER TABLE lumen.feedback MATERIALIZE INDEX emb_idx SETTINGS mutations_sync = 2;

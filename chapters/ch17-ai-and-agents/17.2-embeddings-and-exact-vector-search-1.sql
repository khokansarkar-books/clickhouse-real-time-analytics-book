-- Mastering ClickHouse, Chapter 17: Section 17.2
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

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

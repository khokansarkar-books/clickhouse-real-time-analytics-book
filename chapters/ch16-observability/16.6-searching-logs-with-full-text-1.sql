-- Mastering ClickHouse, Chapter 16: Section 16.6
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

CREATE TABLE lumen.app_logs
(
    ts          DateTime64(3),
    service     LowCardinality(String),
    level       LowCardinality(String),
    message     String,
    INDEX message_idx message TYPE text(tokenizer = splitByNonAlpha)
)
ENGINE = MergeTree
PARTITION BY toDate(ts)
ORDER BY (service, ts);

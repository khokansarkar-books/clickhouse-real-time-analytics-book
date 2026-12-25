-- Mastering ClickHouse, Chapter 17: Section 17.3 (QBit: choose precision at query time)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

CREATE TABLE lumen.feedback_q
(feedback_id UInt64, city LowCardinality(String), embedding QBit(Float32, 768))
ENGINE = MergeTree ORDER BY (city, feedback_id);

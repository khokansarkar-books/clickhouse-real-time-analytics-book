-- Mastering ClickHouse, Chapter 7: Section 7.5 (Continuous loading with S3Queue)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

-- 1. A queue table that watches the bucket
CREATE TABLE payments_queue
(
    payment_id String, rider_id UInt32, amount Decimal(10, 2),
    currency LowCardinality(String), paid_at DateTime
)
ENGINE = S3Queue('https://lumen-partner-drop.s3.eu-west-1.amazonaws.com/payments/*/*/*.csv',
                 'CSVWithNames')
SETTINGS mode = 'unordered';

-- 2. A materialized view that moves each file's rows into the real table
CREATE MATERIALIZED VIEW payments_queue_mv TO payments AS
SELECT * FROM payments_queue;

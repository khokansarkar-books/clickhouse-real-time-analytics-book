-- Mastering ClickHouse, Chapter 4: Section 4.2 (Tables)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

CREATE TABLE riders
(
    rider_id     UInt32,
    name         String,
    email        String,
    home_city    LowCardinality(String),
    plan         Enum8('pay_as_you_go' = 1, 'monthly' = 2, 'annual' = 3),
    signup_date  Date,
    is_active    Bool DEFAULT true,
    updated_at   DateTime DEFAULT now() COMMENT 'Last change from the source system'
)
ENGINE = ReplacingMergeTree(updated_at)
ORDER BY rider_id;

-- Mastering ClickHouse, Chapter 4: Section 4.3 (UPDATE)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

ALTER TABLE riders MODIFY SETTING
    enable_block_number_column = 1,
    enable_block_offset_column = 1;

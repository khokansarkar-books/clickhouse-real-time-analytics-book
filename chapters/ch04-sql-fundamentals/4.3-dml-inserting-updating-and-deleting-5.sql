-- Mastering ClickHouse, Chapter 4: Section 4.3 (UPDATE)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

CREATE TABLE riders_v2 AS riders
SETTINGS enable_block_number_column = 1, enable_block_offset_column = 1;
INSERT INTO riders_v2 SELECT * FROM riders;
EXCHANGE TABLES riders AND riders_v2;
DROP TABLE riders_v2;

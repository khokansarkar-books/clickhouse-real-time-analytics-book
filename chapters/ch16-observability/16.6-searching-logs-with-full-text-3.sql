-- Mastering ClickHouse, Chapter 16: Section 16.6
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

ALTER TABLE lumen.app_logs ADD INDEX message_idx message TYPE text(tokenizer = splitByNonAlpha);
ALTER TABLE lumen.app_logs MATERIALIZE INDEX message_idx SETTINGS mutations_sync = 2;

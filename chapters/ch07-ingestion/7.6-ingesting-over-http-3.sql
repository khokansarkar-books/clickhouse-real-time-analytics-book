-- Mastering ClickHouse, Chapter 7: Section 7.6 (Pulling data from an external API)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

INSERT INTO fx_rates
SELECT * FROM url('https://api.example.com/fx/latest.json', 'JSONEachRow');

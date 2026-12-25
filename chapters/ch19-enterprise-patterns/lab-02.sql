-- Mastering ClickHouse, Chapter 19: Lab: Multi-tenant partner analytics
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

INSERT INTO lumen.partner_events
SELECT if(number % 10 < 8, 1, 2 + number % 50),
       now() - toIntervalSecond(number % 2592000),
       number % 20000,
       ['unlock', 'lock', 'battery_low', 'move'][number % 4 + 1],
       number
FROM numbers(50000000);

-- Mastering ClickHouse, Chapter 7: Section 7.7
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT plan, count()
FROM postgresql('pg.lumen.internal:5432', 'lumen_app', 'riders', 'readonly_user', '<password>')
GROUP BY plan;

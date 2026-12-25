-- Mastering ClickHouse, Chapter 17: Section 17.4
-- Fragment: the query vector is elided ([ ... ]).
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

WITH [ ... ] AS q,
semantic AS (
    SELECT feedback_id, row_number() OVER (ORDER BY cosineDistance(embedding, q)) AS r
    FROM lumen.feedback WHERE city = 'Paris'
    ORDER BY cosineDistance(embedding, q) LIMIT 50
),
keyword AS (
    SELECT feedback_id, row_number() OVER (ORDER BY created_at DESC) AS r
    FROM lumen.feedback WHERE city = 'Paris' AND hasToken(text, 'refund')
    ORDER BY created_at DESC LIMIT 50
)
SELECT feedback_id, sum(1 / (60 + r)) AS score
FROM (SELECT * FROM semantic UNION ALL SELECT * FROM keyword)
GROUP BY feedback_id
ORDER BY score DESC
LIMIT 10;

-- =========================================================
-- Day 2 - SQL notes (SQLBolt lessons 1-6)
-- Write the query in your own words, and a comment explaining it.
-- =========================================================

-- 1. SELECT + WHERE (e.g. all transactions from Australia)
SELECT * FROM transactions
WHERE country = 'Australia';

-- 2. LIKE (e.g. products whose description contains 'HEART')
SELECT DISTINCT description FROM transactions
WHERE description LIKE '%HEART%';

-- 3. DISTINCT + ORDER BY + LIMIT (e.g. first 20 countries alphabetically)
SELECT DISTINCT country FROM transactions
ORDER BY country
LIMIT 20;

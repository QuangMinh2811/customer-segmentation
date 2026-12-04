-- =========================================================
-- Day 4 - SQL notes (SQLBolt lessons 7-12) + data quality hunt
-- =========================================================


-- ========== PART 1: SQLBolt notes (fill in as you go) ==========

-- ---------- Lesson 7: OUTER JOINs (LEFT JOIN) ----------
-- Difference between INNER JOIN and LEFT JOIN (in my own words): INNER combine two table which have a matching row (define by ON constraint), while LEFT includes row from table A regardless of matching is found in B



-- ---------- Lesson 8: NULLs ----------
-- Why "= NULL" doesn't work, and what to use instead: cause NULL means missing or unknown. Use IS/IS NOT NULL to check a column for NULL



-- ---------- Lesson 9: Expressions ----------
-- Calculating new values in a query, and naming them with AS
-- How I'd calculate revenue in my data: quantity*price AS revenue



-- ---------- Lesson 10: Aggregates (COUNT, SUM, AVG, MIN, MAX) ----------
-- What GROUP BY does (in my own words): grouping rows that have same value in specified column



-- ---------- Lesson 11: Aggregates part 2 (HAVING) ----------
-- Difference between WHERE and HAVING: WHERE filters rows before grouping, HAVING filters groups after GROUP BY



-- ---------- Lesson 12: Order of execution ----------
-- The order SQL actually runs a query (write it out):
-- 1. FROM and JOIN
-- 2. WHERE
-- 3. GROUP BY
-- 4. HAVING
-- 5. SELECT
-- 6. DISTINCT
-- 7. ORDER BY
-- 8. LIMIT/OFFSET



-- ========== PART 2: Data quality hunt (after Part B Q5-Q8) ==========
-- Use today's skills (GROUP BY, NULL, COUNT) to dig deeper.
-- Write each query yourself. No answers given this time!

-- H1. List every NON-product stock code (codes made only of letters)
--     with how many rows each has, most common first.
--     Hint: WHERE stockcode GLOB '[A-Za-z]*'   (GLOB = pattern match in SQLite)
SELECT stockcode, count(*) as row1 FROM transactions
WHERE stockcode GLOB '[A-Za-z]*'
GROUP BY stockcode
ORDER BY row1 DESC;

-- H2. How many rows have negative quantity but an invoice that does NOT start with 'C'?
--     Look at a few. What do their descriptions and prices look like? the prices are 0 and the descriptions usually are note or NULL
SELECT count(*) FROM transactions
WHERE quantity<0 AND invoice NOT Like "C%";

-- H3. How many rows have a missing description? Do those rows have a price? 4382 rows and they don't have price
SELECT count(*), sum(price) as zero_price FROM transactions
WHERE description IS NULL;

-- H4. What share of rows (%) have no customer_id? 22.8%
--     Hint: COUNT(*) counts all rows, COUNT(customer_id) skips NULLs.
SELECT 	COUNT(*) as total_row, 
		COUNT(customer_id) as total_customer_id, 
		ROUND(100.0 * (COUNT(*) - COUNT(customer_id)) / COUNT(*), 1) as percentage_missing_customer FROM transactions

-- H5. CHALLENGE: Which countries have the most rows with missing customer_id?
--     Use GROUP BY and ORDER BY.
SELECT country, count(*) as missing_row FROM transactions
WHERE customer_id IS NULL
GROUP BY country
ORDER BY missing_row DESC;
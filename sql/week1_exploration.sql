-- =========================================================
-- Week 1 - Exploring the Online Retail II data
-- Try writing each query YOURSELF first using the question.
-- Only look at the answer below it if you get stuck.
-- =========================================================


-- ---------- Part A: Get to know the data (Day 3) ----------

-- Q1. Look at the first 10 rows.
SELECT * FROM transactions LIMIT 10;

-- Q2. How many rows are there?
SELECT COUNT(*) AS total_rows FROM transactions;

-- Q3. How many unique invoices, customers, products and countries?
SELECT
    COUNT(DISTINCT invoice)     AS invoices,
    COUNT(DISTINCT customer_id) AS customers,
    COUNT(DISTINCT stockcode)   AS products,
    COUNT(DISTINCT country)     AS countries
FROM transactions;

-- Q4. What date range does the data cover?
SELECT MIN(invoicedate) AS first_date, MAX(invoicedate) AS last_date
FROM transactions;


-- ---------- Part B: Spot data quality problems (Day 4) ----------
-- Write down every problem you find. You'll clean these in Week 2.

-- Q5. How many rows have no customer_id?
SELECT COUNT(*) AS missing_customer
FROM transactions
WHERE customer_id IS NULL;

-- Q6. How many rows have negative quantity? (Hint: look at invoices starting with 'C')
SELECT COUNT(*) AS negative_qty
FROM transactions
WHERE quantity < 0;

SELECT invoice, stockcode, description, quantity, price
FROM transactions
WHERE invoice LIKE 'C%'
LIMIT 10;

-- Q7. Are there rows with a price of zero or less?
SELECT COUNT(*) AS bad_price
FROM transactions
WHERE price <= 0;

-- Q8. Are there exact duplicate rows?
SELECT COUNT(*) - (SELECT COUNT(*) FROM (SELECT DISTINCT * FROM transactions)) AS duplicate_rows
FROM transactions;


-- ---------- Part C: First business questions (Day 5) ----------
-- For these, only use "clean-ish" rows: quantity > 0 and price > 0

-- Q9. Total revenue by country, top 10. UK customers generate 85.7% of product revenue (£17.2M of £20.1M). The business depends heavily on one market; international growth is an opportunity.
SELECT country, sum(quantity*price) as revenue FROM transactions
WHERE quantity>0 and price>0 
	  AND stockcode NOT IN ('POST', 'DOT', 'M', 'C2', 'D', 'S', 'BANK CHARGES', 'ADJUST', 'AMAZONFEE', 'PADS', 'B', 'CRUK', 'm')
GROUP BY country
ORDER BY revenue DESC
LIMIT 10;

-- Q10. Top 10 products by revenue. Regency Cakestand 3 Tier is the top product at £345k, and 4 of the top 10 are Christmas or decoration items
SELECT stockcode, sum(quantity*price) as revenue, description FROM transactions
WHERE quantity>0 and price>0 
	  AND stockcode NOT IN ('POST', 'DOT', 'M', 'C2', 'D', 'S', 'BANK CHARGES', 'ADJUST', 'AMAZONFEE', 'PADS', 'B', 'CRUK', 'm')
GROUP BY stockcode, description
ORDER BY revenue DESC
LIMIT 10;

-- Q11. Revenue by month. Which months are biggest? Is there a seasonal pattern? Revenue climbs from September, peaks in November (2010: £1.44M; 2011: £1.46M), then falls back to about £500–700k in Jan–Feb. November is about 2–2.5× a normal month. Dec 2011 looks like a big drop (£616k), but the data stops on 9 Dec so it's a partial month, not a real decline.
SELECT strftime('%Y-%m', invoicedate) AS month, sum(quantity*price) as revenue FROM transactions
WHERE quantity>0 and price>0 
	  AND stockcode NOT IN ('POST', 'DOT', 'M', 'C2', 'D', 'S', 'BANK CHARGES', 'ADJUST', 'AMAZONFEE', 'PADS', 'B', 'CRUK', 'm')
GROUP BY month
ORDER BY month;

-- Q12. Average order value (revenue per invoice). Average order value £508.81. That's large for gift items, which suggests many customers are businesses buying wholesale, not individuals.
SELECT round(sum(quantity*price)/COUNT(distinct invoice), 2) as avg_revenue FROM transactions
WHERE quantity>0 and price>0 
	  AND stockcode NOT IN ('POST', 'DOT', 'M', 'C2', 'D', 'S', 'BANK CHARGES', 'ADJUST', 'AMAZONFEE', 'PADS', 'B', 'CRUK', 'm');

-- Q13. CHALLENGE: Top 10 customers by revenue, with their number of orders.
-- (Try this one fully on your own.)
SELECT sum(quantity*price) as revenue, customer_id, COUNT(DISTINCT invoice) AS invoice_per_cus FROM transactions
WHERE quantity>0 and price>0 and customer_id IS NOT NULL
	  AND stockcode NOT IN ('POST', 'DOT', 'M', 'C2', 'D', 'S', 'BANK CHARGES', 'ADJUST', 'AMAZONFEE', 'PADS', 'B', 'CRUK', 'm')
GROUP BY customer_id
ORDER BY revenue DESC
LIMIT 10;
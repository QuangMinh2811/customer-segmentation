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

-- Q9. Total revenue by country, top 10.
SELECT
    country,
    ROUND(SUM(quantity * price), 2) AS revenue
FROM transactions
WHERE quantity > 0 AND price > 0
GROUP BY country
ORDER BY revenue DESC
LIMIT 10;

-- Q10. Top 10 products by revenue.
SELECT
    stockcode,
    description,
    ROUND(SUM(quantity * price), 2) AS revenue
FROM transactions
WHERE quantity > 0 AND price > 0
GROUP BY stockcode, description
ORDER BY revenue DESC
LIMIT 10;

-- Q11. Revenue by month. Which months are biggest? Is there a seasonal pattern?
SELECT
    SUBSTR(invoicedate, 1, 7) AS month,
    ROUND(SUM(quantity * price), 2) AS revenue,
    COUNT(DISTINCT invoice) AS orders
FROM transactions
WHERE quantity > 0 AND price > 0
GROUP BY month
ORDER BY month;

-- Q12. Average order value (revenue per invoice).
SELECT
    ROUND(SUM(quantity * price) / COUNT(DISTINCT invoice), 2) AS avg_order_value
FROM transactions
WHERE quantity > 0 AND price > 0;

-- Q13. CHALLENGE: Top 10 customers by revenue, with their number of orders.
-- (Try this one fully on your own.)

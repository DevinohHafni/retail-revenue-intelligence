-- BUSINESS QUESTIONS FOR DATA ANALYSIS
-- Problem: Revenue Optimization & Customer Insights
-- =========================================
select * from revenue limit 20;
-- 1. Which products generate the highest revenue (not just quantity sold)?
-- Helps identify truly valuable products for business focus
SELECT stockcode, SUM(revenue) AS total_revenue
FROM revenue
WHERE iscancelled = false
GROUP BY stockcode
ORDER BY total_revenue DESC
LIMIT 10;
-- 2. What is the monthly revenue trend over time?
-- Helps detect seasonality, peak sales periods, and growth patterns
SELECT year, month, SUM(revenue) AS monthly_revenue
FROM revenue
WHERE iscancelled = false
GROUP BY year, month
ORDER BY year, month;
-- 3. Who are the top 10 customers contributing the most revenue?
-- Identifies high-value (VIP) customers for targeted marketing
SELECT customerid, SUM(revenue) AS total_spent
FROM revenue
WHERE iscancelled = false AND customerid IS NOT NULL
GROUP BY customerid
ORDER BY total_spent DESC
LIMIT 10;
-- 4. What percentage of total revenue comes from repeat customers?
-- Measures customer retention and loyalty
SELECT 
    CASE 
        WHEN COUNT(invoiceno) > 1 THEN 'Repeat'
        ELSE 'One-time'
    END AS customer_type,
    COUNT(DISTINCT customerid) AS num_customers
FROM revenue
WHERE customerid IS NOT NULL AND iscancelled = false
GROUP BY customerid;
-- 5. Which customers are showing a decline in purchase frequency?
-- Helps detect potential churn early
SELECT customerid, MAX(invoicedate) AS last_purchase
FROM revenue
WHERE customerid IS NOT NULL AND iscancelled = false
GROUP BY customerid
ORDER BY last_purchase ASC
LIMIT 10;
-- 6. Which countries generate the highest revenue vs highest order volume?
-- Helps compare demand vs profitability across regions
SELECT country, SUM(revenue) AS total_revenue
FROM revenue
WHERE iscancelled = false
GROUP BY country
ORDER BY total_revenue DESC;
-- 7. Are there regions with high order volume but low revenue?
-- Indicates pricing or product mix issues
SELECT country, 
       SUM(quantity) AS total_quantity,
       SUM(revenue) AS total_revenue
FROM revenue
WHERE iscancelled = 0
GROUP BY country
ORDER BY total_quantity DESC;
-- 8. Which products are frequently bought together?
-- Useful for cross-selling and product bundling strategies
SELECT a.stockcode AS product_1, b.stockcode AS product_2, COUNT(*) AS frequency
FROM revenue a
JOIN revenue b 
ON a.invoiceno = b.invoiceno 
AND a.stockcode < b.stockcode
WHERE a.iscancelled = false AND b.iscancelled = false
GROUP BY product_1, product_2
ORDER BY frequency DESC
LIMIT 10;
-- 9. Which products have high return rates (negative quantity)?
-- Indicates product quality or logistics issues
SELECT stockcode,
       SUM(CASE WHEN quantity < 0 THEN 1 ELSE 0 END) AS returns,
       COUNT(*) AS total_orders
FROM revenue
GROUP BY stockcode
ORDER BY returns DESC
LIMIT 10;
-- 10. What is the average order value (AOV) across customers and regions?
-- Key KPI to measure business performance and customer spending behavior
SELECT AVG(order_total) AS avg_order_value
FROM (
    SELECT invoiceno, SUM(revenue) AS order_total
    FROM revenue
    WHERE iscancelled = false
    GROUP BY invoiceno
) sub;
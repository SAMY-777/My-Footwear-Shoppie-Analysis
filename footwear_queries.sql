-- My Footwear Shop: business questions (PostgreSQL, table "sales")
-- net_revenue and net_profit include delivered orders only

-- Q1. Revenue, profit and margin by year
SELECT EXTRACT(YEAR FROM order_date) AS year, COUNT(*) AS orders,
       SUM(net_revenue) AS revenue, SUM(net_profit) AS profit,
       ROUND(100.0 * SUM(net_profit) / SUM(net_revenue), 1) AS margin_pct
FROM sales
GROUP BY 1
ORDER BY 1;

-- Q2. Which categories sell the most?
SELECT category, SUM(quantity) AS pairs, SUM(net_revenue) AS revenue,
       ROUND(100.0 * SUM(net_profit) / SUM(net_revenue), 1) AS margin_pct
FROM sales
WHERE order_status = 'Delivered'
GROUP BY category
ORDER BY revenue DESC;

-- Q3. Top 10 products by revenue
SELECT product, SUM(net_revenue) AS revenue, COUNT(*) AS orders
FROM sales
GROUP BY product
ORDER BY revenue DESC
LIMIT 10;

-- Q4. Best selling size for each gender (excluding kids)
WITH s AS (
    SELECT gender, size_uk, SUM(quantity) AS pairs,
           RANK() OVER (PARTITION BY gender ORDER BY SUM(quantity) DESC) AS rnk
    FROM sales
    WHERE order_status = 'Delivered' AND category <> 'Kids'
    GROUP BY gender, size_uk
)
SELECT gender, size_uk, pairs FROM s WHERE rnk <= 3 ORDER BY gender, rnk;

-- Q5. Return rate by sales channel
SELECT sales_channel, COUNT(*) AS orders,
       ROUND(100.0 * COUNT(*) FILTER (WHERE order_status = 'Returned') / COUNT(*), 1) AS return_pct
FROM sales
GROUP BY sales_channel
ORDER BY return_pct DESC;

-- Q6. Why are products returned?
SELECT return_reason, COUNT(*) AS returns,
       ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 1) AS share_pct
FROM sales
WHERE order_status = 'Returned'
GROUP BY return_reason
ORDER BY returns DESC;

-- Q7. How much do we sell at each discount level?
SELECT discount_percent, COUNT(*) AS orders, ROUND(AVG(quantity), 2) AS avg_pairs,
       ROUND(100.0 * SUM(net_profit) / SUM(net_revenue), 1) AS margin_pct
FROM sales
GROUP BY discount_percent
ORDER BY discount_percent;

-- Q8. Loyalty members compared with other customers
SELECT loyalty_member, COUNT(DISTINCT customer_id) AS customers,
       ROUND(SUM(net_revenue) / COUNT(DISTINCT customer_id)) AS revenue_per_customer,
       ROUND(1.0 * COUNT(*) / COUNT(DISTINCT customer_id), 2) AS orders_per_customer
FROM sales
GROUP BY loyalty_member;

-- Q9. New, returning and loyal customers
SELECT customer_segment, COUNT(DISTINCT customer_id) AS customers, SUM(net_revenue) AS revenue
FROM sales
GROUP BY customer_segment
ORDER BY revenue DESC;

-- Q10. City performance
SELECT city, COUNT(*) AS orders, SUM(net_revenue) AS revenue,
       ROUND(AVG(review_rating)::numeric, 2) AS avg_rating
FROM sales
GROUP BY city
ORDER BY revenue DESC;

-- SQL Sales Analysis (SQLite, practice data)
-- Tables: customers, orders, products

-- 1. Customers from Tirunelveli
SELECT * FROM customers
WHERE city = 'Tirunelveli';

-- 2. Revenue of each order
SELECT o.order_id, p.product_name, o.quantity * p.price AS revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id
ORDER BY revenue DESC;

-- 3. Revenue by category
SELECT p.category, SUM(o.quantity * p.price) AS total_revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.category
ORDER BY total_revenue DESC;

-- 4. Top 5 customers
SELECT c.name, SUM(o.quantity * p.price) AS total_revenue
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON o.product_id = p.product_id
GROUP BY c.name
ORDER BY total_revenue DESC
LIMIT 5;

-- 5. Rank customers by revenue
SELECT c.name, SUM(o.quantity * p.price) AS total_revenue,
  RANK() OVER (ORDER BY SUM(o.quantity * p.price) DESC) AS revenue_rank
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON o.product_id = p.product_id
GROUP BY c.name
ORDER BY revenue_rank;

-- 6. Customer type
WITH customer_totals AS (
SELECT c.name, SUM(o.quantity * p.price) AS total_revenue
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON o.product_id = p.product_id
GROUP BY c.name
)
SELECT name, total_revenue,
  CASE
    WHEN total_revenue >= 50000 THEN 'VIP'
    WHEN total_revenue >= 20000 THEN 'Regular'
    ELSE 'Low'
  END AS customer_type
FROM customer_totals
ORDER BY total_revenue DESC;

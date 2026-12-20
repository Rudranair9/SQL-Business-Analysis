-- 1. Total Revenue, Total Orders, and Total Units Sold (Overall KPIs)
SELECT
    COUNT(o.order_id) AS total_orders,
    SUM(o.quantity) AS total_units_sold,
    ROUND(SUM(o.quantity * p.unit_price), 2) AS total_revenue,
    ROUND(AVG(o.quantity * p.unit_price), 2) AS avg_order_value
FROM orders o
JOIN products p ON o.product_id = p.product_id;

-- 2. Revenue by Product Category (Top-performing categories)
SELECT
    p.category,
    COUNT(o.order_id) AS orders_count,
    SUM(o.quantity) AS units_sold,
    ROUND(SUM(o.quantity * p.unit_price), 2) AS category_revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.category
ORDER BY category_revenue DESC;

-- 3. Top 5 High-Value Customers (JOIN across all 3 tables)
SELECT
    c.customer_name,
    c.city,
    c.segment,
    COUNT(o.order_id) AS total_orders,
    ROUND(SUM(o.quantity * p.unit_price), 2) AS total_spent
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON o.product_id = p.product_id
GROUP BY c.customer_id, c.customer_name, c.city, c.segment
ORDER BY total_spent DESC
LIMIT 5;

-- 4. Revenue by City & Customer Segment
SELECT
    c.city,
    c.segment,
    ROUND(SUM(o.quantity * p.unit_price), 2) AS revenue
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON o.product_id = p.product_id
GROUP BY c.city, c.segment
ORDER BY revenue DESC;

-- 5. High-Value Orders Over $500 (Filtering with WHERE)
SELECT
    o.order_id,
    o.order_date,
    c.customer_name,
    p.product_name,
    o.quantity,
    ROUND(o.quantity * p.unit_price, 2) AS order_total
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON o.product_id = p.product_id
WHERE (o.quantity * p.unit_price) > 500
ORDER BY order_total DESC;

-- 6. Monthly Sales Trend (April vs. May 2025)
SELECT
    SUBSTR(o.order_date, 1, 7) AS order_month,
    COUNT(o.order_id) AS total_orders,
    ROUND(SUM(o.quantity * p.unit_price), 2) AS monthly_revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY order_month
ORDER BY order_month;
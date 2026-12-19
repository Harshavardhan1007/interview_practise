-- 1
WITH customers AS (SELECT * FROM (VALUES (1)) t(customer_id)),
orders AS (SELECT * FROM (VALUES (11,1,100),(12,1,100),(13,1,100)) t(order_id, customer_id, order_amount)),
reviews AS (SELECT * FROM (VALUES (21,1),(22,1)) t(review_id, customer_id)),
cust_orders AS (
    SELECT c.customer_id, SUM(o.order_amount) AS revenue
    FROM customers c
    JOIN orders o ON o.customer_id = c.customer_id
    GROUP BY c.customer_id
)
SELECT c.customer_id, c.revenue, COUNT(r.review_id) AS review_count
FROM cust_orders c
left join reviews r ON r.customer_id = c.customer_id
GROUP BY c.customer_id, c.revenue
ORDER BY c.customer_id;
-- 2
SELECT p.name, p.product_id,oi.order_id
FROM order_items oi
JOIN products p ON p.product_id = oi.product_id
ORDER BY p.product_id, oi.order_id
LIMIT 5;
-- 3
SELECT p.name
FROM products p
LEFT JOIN order_items oi ON p.product_id = oi.product_id
WHERE oi.order_id IS NULL
ORDER BY p.name;
-- 4
SELECT COUNT(*) AS total_orders FROM orders;
-- 5
SELECT COUNT(*) AS total_order_items FROM order_items;
-- 6
with total_order_cnt as (SELECT COUNT(*) AS total_orders
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY o.order_id)
select count(total_orders) AS total_order_items from total_order_cnt;
-- 7 
SELECT count(distinct order_id) AS total_order_items
from order_items ;

SELECT COUNT(*) FROM products p
LEFT JOIN order_items oi ON p.product_id = oi.product_id
WHERE oi.order_id IS NULL;

SELECT COUNT(*) FROM products p
LEFT JOIN order_items oi ON p.product_id = oi.product_id
AND oi.order_id IS NULL;
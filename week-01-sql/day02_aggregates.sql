-- 1
SELECT COUNT(*), COUNT(coupon_code), COUNT(DISTINCT customer_id)
FROM orders;
-- 2
SELECT MIN(price), MAX(price), AVG(price), SUM(price)
FROM products;
-- 3
SELECT COALESCE(NULLIF(TRIM(status),''),'unknown') AS status_clean, COUNT(*) AS orders
FROM orders
GROUP BY COALESCE(NULLIF(TRIM(status),''),'unknown')
ORDER BY orders DESC;
-- 4
SELECT customer_id, COUNT(*) AS order_count
FROM orders
group by customer_id
ORDER BY COUNT(*) DESC ,customer_id asc
LIMIT 5;
-- 5
SELECT product_id, SUM(quantity * unit_price) AS revenue
FROM order_items
GROUP BY product_id
ORDER BY revenue DESC
LIMIT 5;
-- 6
WITH order_status_clean AS(
    SELECT status, COALESCE(NULLIF(TRIM(status),''),'unknown') AS status_clean
        FROM orders
)
SELECT status_clean, count(*) AS orders
FROM order_status_clean
GROUP BY status_clean
ORDER BY orders DESC;
-- 7
SELECT customer_id, count(*) AS order_count
FROM orders
Group by customer_id
HAVING count(*) >= 20
ORDER BY order_count DESC, customer_id asc;
-- 8 
SELECT customer_id, count(*) AS order_count
FROM orders
WHERE status = 'delivered'
Group by customer_id
HAVING count(*) >= 20
ORDER BY order_count DESC;
-- 9
SELECT customer_id,
    count(*) AS total_orders,
    SUM(CASE WHEN status = 'delivered' THEN 1 ELSE 0 END) AS delivered_orders,
    SUM(CASE WHEN status = 'cancelled' THEN 1 ELSE 0 END) AS cancelled_orders,
    ROUND((SUM(CASE WHEN status = 'cancelled' THEN 1 ELSE 0 END) * 100.0 / COUNT(*)),1) AS cancel_rate_pct
FROM orders
GROUP BY customer_id
HAVING count(*) >= 15 and (SUM(CASE WHEN status = 'cancelled' THEN 1 ELSE 0 END) * 100.0 / COUNT(*)) > 20
ORDER BY cancel_rate_pct DESC, customer_id asc
LIMIT 10;
-- 10
SELECT count(*) AS total_orders
FROM orders
where customer_id =4533
and status = 'delivered';
-- 11
WITH order_counts AS (
    SELECT customer_id,
        count(*) AS total_orders,
        SUM(CASE WHEN status = 'delivered' THEN 1 ELSE 0 END) AS delivered_orders,
        SUM(CASE WHEN status = 'cancelled' THEN 1 ELSE 0 END) AS cancelled_orders,
        (SUM(CASE WHEN status = 'cancelled' THEN 1 ELSE 0 END) * 100.0 / COUNT(*)) AS cancel_rate_pct
    FROM orders
    GROUP BY customer_id
)
SELECT customer_id, total_orders, delivered_orders, cancelled_orders, ROUND(cancel_rate_pct, 1) AS cancel_rate_pct
FROM order_counts
WHERE total_orders >= 15 and cancel_rate_pct > 20
ORDER BY cancel_rate_pct DESC, customer_id asc
LIMIT 10;
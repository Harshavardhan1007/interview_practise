-- Day 1: SELECT, WHERE, DISTINCT, ORDER BY, LIMIT (15 Dec 2026)

-- 1. 10 most expensive products
SELECT name, category, price FROM products ORDER BY price DESC LIMIT 10;

-- 2. Distinct payment modes
SELECT DISTINCT payment_mode FROM orders;

-- 3. 5 most recent orders with a coupon
SELECT order_id, customer_id, coupon_code, order_ts
FROM orders WHERE coupon_code IS NOT NULL
ORDER BY order_ts DESC LIMIT 5;

-- 4. Electronics under 10,000, cheapest first
SELECT product_id, name, category, price
FROM products WHERE category = 'Electronics' AND price < 10000
ORDER BY price ASC;

-- 5. December 2026 orders (half-open range, not BETWEEN)
SELECT order_id, customer_id, order_ts, status
FROM orders
WHERE order_ts >= '2026-12-01' AND order_ts < '2027-01-01'
ORDER BY order_ts DESC LIMIT 10;

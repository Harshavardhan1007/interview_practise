
-- 1
SELECT COUNT(*), COUNT(city) FROM customers;
-- 2
SELECT COUNT(*) FROM customers WHERE city IS NULL;
-- 3
SELECT COUNT(*) FROM customers WHERE city <> 'Mumbai' or city IS NULL;
-- 4
SELECT COUNT(*) FROM orders WHERE status IS NULL OR status = '';
-- 5
SELECT name, COALESCE(city, 'Unknown') AS city
 FROM customers LIMIT 2;
-- 6
SELECT name, price, 
    CASE
        WHEN price < 1000 THEN 'Budget'
        WHEN price >= 1000 and price < 10000 THEN 'Mid'
        WHEN price IS NULL THEN 'Unknown'
        ELSE 'Premium'
    END AS price_band
FROM products
LIMIT 2;
-- 7 
SELECT order_id, status, COALESCE(NULLIF(TRIM(status),''),'unknown') AS status_clean
FROM orders
limit 10;
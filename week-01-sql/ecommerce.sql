DROP TABLE IF EXISTS order_items, orders, products, customers CASCADE;

CREATE TABLE customers (
  customer_id INT PRIMARY KEY,
  name        TEXT NOT NULL,
  city        TEXT,
  signup_date DATE NOT NULL
);

CREATE TABLE products (
  product_id INT PRIMARY KEY,
  name       TEXT NOT NULL,
  category   TEXT NOT NULL,
  price      NUMERIC(10,2) NOT NULL
);

CREATE TABLE orders (
  order_id      INT PRIMARY KEY,
  customer_id   INT NOT NULL REFERENCES customers(customer_id),
  order_ts      TIMESTAMP NOT NULL,
  status        TEXT,
  payment_mode  TEXT,
  coupon_code   TEXT
);

CREATE TABLE order_items (
  order_id   INT NOT NULL REFERENCES orders(order_id),
  product_id INT NOT NULL REFERENCES products(product_id),
  quantity   INT NOT NULL,
  unit_price NUMERIC(10,2) NOT NULL,
  PRIMARY KEY (order_id, product_id)
);

SELECT setseed(0.42);

INSERT INTO customers
SELECT g,
       'Customer ' || g,
       CASE WHEN random() < 0.05 THEN NULL
            ELSE (ARRAY['Bangalore','Mumbai','Delhi','Hyderabad','Chennai','Pune','Kolkata'])[1 + floor(random()*7)::int] END,
       DATE '2024-01-01' + floor(random()*700)::int
FROM generate_series(1, 5000) g;

INSERT INTO products
SELECT g,
       c.category || ' item ' || g,
       c.category,
       round((c.base * (0.5 + random()))::numeric, 2)
FROM generate_series(1, 200) g
CROSS JOIN LATERAL (
  SELECT (ARRAY['Electronics','Fashion','Home','Books','Beauty','Grocery','Sports'])[1 + (g % 7)] AS category,
         (ARRAY[15000,1500,2500,400,800,300,2000])[1 + (g % 7)] AS base
) c;

INSERT INTO orders
SELECT g,
       1 + floor(random()*5000)::int,
       TIMESTAMP '2025-01-01' + random() * INTERVAL '730 days',
       CASE WHEN r < 0.80 THEN 'delivered'
            WHEN r < 0.90 THEN 'cancelled'
            WHEN r < 0.95 THEN 'returned'
            WHEN r < 0.98 THEN 'shipped'
            ELSE NULL END,
       (ARRAY['UPI','Card','COD','Wallet'])[1 + floor(random()*4)::int],
       CASE WHEN random() < 0.2 THEN (ARRAY['NEW50','FEST10','FLAT100'])[1 + floor(random()*3)::int] END
FROM (SELECT g, random() AS r FROM generate_series(1, 50000) g) s;

INSERT INTO order_items
SELECT x.order_id, x.product_id, 1 + floor(random()*3)::int, p.price
FROM (
  SELECT DISTINCT o.order_id, 1 + floor(random()*200)::int AS product_id
  FROM orders o
  CROSS JOIN LATERAL generate_series(1, 1 + (o.order_id * 7919) % 3) n
) x
JOIN products p ON p.product_id = x.product_id;

SELECT 'customers' AS tbl, COUNT(*) FROM customers
UNION ALL SELECT 'products', COUNT(*) FROM products
UNION ALL SELECT 'orders', COUNT(*) FROM orders
UNION ALL SELECT 'order_items', COUNT(*) FROM order_items;

SELECT * FROM users;

SELECT * FROM users
WHERE created_at >= '2024-01-01' AND created_at < '2025-01-01';

SELECT * FROM users
WHERE age < 30 AND gender = 'female';

SELECT product_name, price FROM products;

SELECT u.name, o.order_date
FROM orders AS o
JOIN users AS u ON o.user_id = u.id;

SELECT
  p.product_name,
  oi.quantity,
  p.price AS unit_price,
  p.price * oi.quantity AS amount
FROM order_items AS oi
JOIN products AS p ON oi.product_id = p.id;

SELECT
  u.id,
  u.name,
  COUNT(o.id) AS order_count
FROM users AS u
LEFT JOIN orders AS o ON u.id = o.user_id
GROUP BY u.id, u.name;

SELECT
  u.id,
  u.name,
  COALESCE(SUM(p.price * oi.quantity), 0) AS total_amount
FROM users AS u
LEFT JOIN orders AS o ON u.id = o.user_id
LEFT JOIN order_items AS oi ON o.id = oi.order_id
LEFT JOIN products AS p ON oi.product_id = p.id
GROUP BY u.id, u.name;

SELECT
  u.name,
  SUM(p.price * oi.quantity) AS total_amount
FROM users AS u
JOIN orders AS o ON u.id = o.user_id
JOIN order_items AS oi ON o.id = oi.order_id
JOIN products AS p ON oi.product_id = p.id
GROUP BY u.id, u.name
ORDER BY total_amount DESC
LIMIT 1;

SELECT
  p.id,
  p.product_name,
  COALESCE(SUM(oi.quantity), 0) AS total_quantity
FROM products AS p
LEFT JOIN order_items AS oi ON p.id = oi.product_id
GROUP BY p.id, p.product_name;

SELECT u.*
FROM users AS u
LEFT JOIN orders AS o ON u.id = o.user_id
WHERE o.id IS NULL;

SELECT order_id
FROM order_items
GROUP BY order_id
HAVING COUNT(DISTINCT product_id) >= 2;

SELECT DISTINCT u.name
FROM users AS u
JOIN orders AS o ON u.id = o.user_id
JOIN order_items AS oi ON o.id = oi.order_id
JOIN products AS p ON oi.product_id = p.id
WHERE p.product_name = 'テレビ';

SELECT
  o.order_date,
  u.name AS user_name,
  p.product_name,
  oi.quantity,
  p.price * oi.quantity AS total_amount
FROM order_items AS oi
JOIN orders AS o ON oi.order_id = o.id
JOIN users AS u ON o.user_id = u.id
JOIN products AS p ON oi.product_id = p.id
ORDER BY oi.id;

SELECT p.product_name
FROM products AS p
JOIN order_items AS oi ON p.id = oi.product_id
GROUP BY p.id, p.product_name
ORDER BY SUM(oi.quantity) DESC
LIMIT 1;

SELECT
  DATE_FORMAT(order_date, '%Y-%m') AS order_month,
  COUNT(*) AS order_count
FROM orders
GROUP BY order_month
ORDER BY order_month;

SELECT p.*
FROM products AS p
LEFT JOIN order_items AS oi ON p.id = oi.product_id
WHERE oi.id IS NULL;

CREATE INDEX idx_order_items_product_id ON order_items (product_id);

SELECT
  u.id,
  u.name,
  COALESCE(AVG(order_totals.order_amount), 0) AS avg_order_amount
FROM users AS u
LEFT JOIN (
  SELECT
    o.id AS order_id,
    o.user_id,
    SUM(p.price * oi.quantity) AS order_amount
  FROM orders AS o
  JOIN order_items AS oi ON o.id = oi.order_id
  JOIN products AS p ON oi.product_id = p.id
  GROUP BY o.id, o.user_id
) AS order_totals ON u.id = order_totals.user_id
GROUP BY u.id, u.name;

SELECT
  u.id,
  u.name,
  MAX(o.order_date) AS latest_order_date
FROM users AS u
JOIN orders AS o ON u.id = o.user_id
GROUP BY u.id, u.name;

INSERT INTO users (id, name, age, gender, created_at)
VALUES (6, '中村愛', 25, 'female', '2025-06-01');

INSERT INTO products (id, product_name, price)
VALUES (6, 'エアコン', 60000);

INSERT INTO orders (id, user_id, order_date)
VALUES (10, 1, '2025-06-10');

INSERT INTO order_items (id, order_id, product_id, quantity)
VALUES (10, 10, 6, 1);

UPDATE users
SET age = 24
WHERE name = '田中美咲';

UPDATE products
SET price = ROUND(price * 1.1);

UPDATE orders
SET order_date = '2024-05-01'
WHERE order_date < '2024-05-01';

DELETE FROM users
WHERE name = '高橋健一';

DELETE FROM order_items
WHERE order_id = 5;

DELETE FROM products
WHERE id NOT IN (
  SELECT DISTINCT product_id FROM order_items
);

-- use joins;

-- CREATE TABLE users (
-- 	id INT PRIMARY KEY AUTO_INCREMENT,
--     name VARCHAR(50),
--     email VARCHAR(50) UNIQUE
-- );

-- CREATE TABLE products (
-- id INT PRIMARY KEY AUTO_INCREMENT,
-- name VARCHAR(50),
-- price DECIMAL(10,2),
-- stock INT
-- );

-- CREATE TABLE orders (
-- 	id INT PRIMARY KEY AUTO_INCREMENT,
-- 	user_id INT,
--     order_date DATE,
--     total_amount DECIMAL(10,2),
--     FOREIGN KEY (user_id) REFERENCES users(id)
-- );

-- CREATE TABLE order_items (
-- 	id INT PRIMARY KEY AUTO_INCREMENT,
--     order_id INT,
--     product_id INT,
--     quantity INT,
--     FOREIGN KEY (order_id) REFERENCES orders(id),
--     FOREIGN KEY (product_id) REFERENCES products(id)
-- );

-- CREATE TABLE payment (
-- 	id INT PRIMARY KEY AUTO_INCREMENT,
--     order_id INT,
--     payment_method VARCHAR(50),
--     status VARCHAR(50),
--     FOREIGN KEY (order_id) REFERENCES orders(id)
-- );

-- INSERT INTO users ( name, email) VALUES
-- ( 'NISHANT', 'shashwat45@gmail.com'),
-- ( 'SEHAR', 'sehar124@gmail.com'),
-- ( 'VARANASI', 'varanasi42@gmail.com');

-- INSERT INTO products (id, name, price, stock) VALUES
-- (1, 'T-SHIRT', 25.00, 100),
-- (2, 'SHOES', 55.00, 200),
-- (3, 'MATCH', 250.00, 10),
-- (4, 'BAG', 50.00, 50);

-- INSERT INTO orders (id, user_id, order_date, total_amount) VALUES
-- (1, 1, '2026-07-08', 50.00),
-- (2, 2, '2026-07-06', 150.00),
-- (3, 3, '2026-07-01', 250.00);

-- INSERT INTO order_items (id, order_id, product_id, quantity) VALUES
-- (1, 1, 1, 2),
-- (2, 2, 3,1),
-- (3, 3, 2,3);

-- INSERT INTO payment (id, order_id, payment_method, status) VALUES
-- (1, 1, 'CARD', 'PAID'),
-- (2, 2, 'CASH', 'PENDING'),
-- (3, 3, 'NET BANKING', 'PAID');

-- SELECT o.id AS order_id, u.name AS customer_name, o.order_date, o.total_amount FROM orders o 
-- JOIN users u 
-- ON o.user_id = u.id;

-- SELECT p.name, SUM(oi.quantity) AS total_sold
-- FROM order_items oi
-- JOIN products p 
-- ON oi.product_id = p.id
-- GROUP BY p.name
-- ORDER BY total_sold DESC
-- LIMIT 5;

-- total sales in april 2025
 
--  SELECT SUM(total_amount)
--  AS total_sales
--  FROM orders
--  WHERE MONTH(order_date) = 7 AND
--  YEAR(order_date) = 2026;

-- low stock

-- SELECT name, stock
-- FROM products
-- WHERE stock < 60;

-- list of total orders of customer

-- SELECT u.name, COUNT(o.id) AS total_orders 
-- FROM users u
-- LEFT JOIN orders o 
-- ON u.id = o.user_id
-- GROUP BY u.name;

-- monthly sales growth

-- SELECT DATE_FORMAT(order_date, '%Y-%m') AS month, SUM(total_amount) AS monthly_sales
--  FROM orders
--  GROUP BY month
--  ORDER BY month;

-- paid ative customer

-- SELECT DISTINCT name, email
-- FROM users u
-- JOIN orders o ON o.user_id = u.id
-- JOIN payment p ON o.id = p.order_id
-- WHERE p.status = 'PAID';

-- top 3 customer

-- SELECT u.name, SUM(o.total_amount) AS total_spent
-- FROM users u
-- JOIN orders o ON u.id = o.user_id
-- GROUP BY u.name
-- ORDER BY total_spent DESC
-- LIMIT 3;
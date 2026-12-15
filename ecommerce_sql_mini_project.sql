-- Project Title: E-Commerce Order & Customer Data Management System

-- TASK 1: DATABASE DESIGN

DROP DATABASE IF EXISTS ecommerce_db;
CREATE DATABASE ecommerce_db;
USE ecommerce_db;

-- 1. Customers Table
CREATE TABLE customers (
customer_id int PRIMARY KEY, 
customer_name varchar(100),
email varchar(100),
city varchar(50),
registration_data date
);

-- 2. Products Table
CREATE TABLE products (
product_id int PRIMARY KEY,
product_name varchar(100) UNIQUE,
category varchar(50),
price DECIMAL(10,2) CHECK (price >=0),
stock_quantity int
);

-- 3. Orders Table
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    order_status VARCHAR(30),
    total_amount DECIMAL(10,2) CHECK (total_amount >= 0),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);


-- 4. Order_Items Table
CREATE TABLE order_items(
item_id INT PRIMARY KEY,
product_id INT,
order_id INT,
quantity INT CHECK (quantity >=0),
unit_price DECIMAL(10,2) CHECK (unit_price >=0),	
FOREIGN KEY(order_id) REFERENCES orders(order_id),
FOREIGN KEY (product_id) REFERENCES products(product_id)
);


-- 5. Payments Table
CREATE TABLE payments(
payment_id INT PRIMARY KEY,
order_id INT,
payment_date date,
payment_mode varchar(30),
payment_status varchar(30),
FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

-- 6. Delivery Table
CREATE TABLE delivery(
delivery_id INT PRIMARY KEY,
order_id INT,
delivery_date date,
delivery_status varchar(30),
FOREIGN KEY (order_id) REFERENCES orders(order_id)
);


-- TASK 2: DATA INSERTION (52 Customers, 32 Products, 105 Orders + Test Errors)

INSERT INTO customers VALUES

(1, 'Arun Kumar', 'arun.1@example.com', 'Chennai', '2025-01-17'),
(2, 'Priya Rajan', 'priya.2@example.com', 'Coimbatore', '2025-01-24'),
(3, 'Karthik S', 'karthik.3@example.com', 'Madurai', '2025-01-31'),
(4, 'Divya Nair', 'divya.4@example.com', 'Trichy', '2025-02-07'),
(5, 'Suresh Babu', 'suresh.5@example.com', 'Salem', '2025-02-14'),
(6, 'Anitha Selvam', 'anitha.6@example.com', 'Bengaluru', '2025-02-21'),
(7, 'Vikram Murugan', 'vikram.7@example.com', 'Hyderabad', '2025-02-28'),
(8, 'Deepa Krishnan', 'deepa.8@example.com', 'Mumbai', '2025-03-07'),
(9, 'Rajesh Devi', 'rajesh.9@example.com', 'Chennai', '2025-03-14'),
(10, 'Meena Raj', 'meena.10@example.com', 'Coimbatore', '2025-03-21'),
(11, 'Prakash Kumar', 'prakash.11@example.com', 'Madurai', '2025-03-28'),
(12, 'Kavitha Rajan', 'kavitha.12@example.com', 'Trichy', '2025-04-04'),
(13, 'Manoj S', 'manoj.13@example.com', 'Salem', '2025-04-11'),
(14, 'Sneha Nair', 'sneha.14@example.com', 'Bengaluru', '2025-04-18'),
(15, 'Dinesh Babu', 'dinesh.15@example.com', 'Hyderabad', '2025-04-25'),
(16, 'Lakshmi Selvam', 'lakshmi.16@example.com', 'Mumbai', '2025-05-02'),
(17, 'Bala Murugan', 'bala.17@example.com', 'Chennai', '2025-05-09'),
(18, 'Swathi Krishnan', 'swathi.18@example.com', 'Coimbatore', '2025-05-16'),
(19, 'Ganesh Devi', 'ganesh.19@example.com', 'Madurai', '2025-05-23'),
(20, 'Nithya Raj', 'nithya.20@example.com', 'Trichy', '2025-05-30'),
(21, 'Ramesh Kumar', 'ramesh.21@example.com', 'Salem', '2025-06-06'),
(22, 'Pooja Rajan', 'pooja.22@example.com', 'Bengaluru', '2025-06-13'),
(23, 'Harish S', 'harish.23@example.com', 'Hyderabad', '2025-06-20'),
(24, 'Revathi Nair', 'revathi.24@example.com', 'Mumbai', '2025-06-27'),
(25, 'Santhosh Babu', 'santhosh.25@example.com', 'Chennai', '2025-07-04'),
(26, 'Keerthana Selvam', 'keerthana.26@example.com', 'Coimbatore', '2025-07-11'),
(27, 'Naveen Murugan', 'naveen.27@example.com', 'Madurai', '2025-07-18'),
(28, 'Shalini Krishnan', 'shalini.28@example.com', 'Trichy', '2025-07-25'),
(29, 'Ashok Devi', 'ashok.29@example.com', 'Salem', '2025-08-01'),
(30, 'Sandhya Raj', 'sandhya.30@example.com', 'Bengaluru', '2025-08-08'),
(31, 'Vignesh Kumar', 'vignesh.31@example.com', 'Hyderabad', '2025-08-15'),
(32, 'Aishwarya Rajan', 'aishwarya.32@example.com', 'Mumbai', '2025-08-22'),
(33, 'Kishore S', 'kishore.33@example.com', 'Chennai', '2025-08-29'),
(34, 'Bhavani Nair', 'bhavani.34@example.com', 'Coimbatore', '2025-09-05'),
(35, 'Mohan Babu', 'mohan.35@example.com', 'Madurai', '2025-09-12'),
(36, 'Janani Selvam', 'janani.36@example.com', 'Trichy', '2025-09-19'),
(37, 'Sathish Murugan', 'sathish.37@example.com', 'Salem', '2025-09-26'),
(38, 'Nandhini Krishnan', 'nandhini.38@example.com', 'Bengaluru', '2025-10-03'),
(39, 'Gokul Devi', 'gokul.39@example.com', 'Hyderabad', '2025-10-10'),
(40, 'Pavithra Raj', 'pavithra.40@example.com', 'Mumbai', '2025-10-17'),
(41, 'Aravind Kumar', 'aravind.41@example.com', 'Chennai', '2025-10-24'),
(42, 'Sowmya Rajan', 'sowmya.42@example.com', 'Coimbatore', '2025-10-31'),
(43, 'Deepak S', 'deepak.43@example.com', 'Madurai', '2025-11-07'),
(44, 'Ramya Nair', 'ramya.44@example.com', 'Trichy', '2025-11-14'),
(45, 'Surya Babu', 'surya.45@example.com', 'Salem', '2025-11-21'),
(46, 'Vaishnavi Selvam', 'vaishnavi.46@example.com', 'Bengaluru', '2025-11-28'),
(47, 'Yogesh Murugan', 'yogesh.47@example.com', 'Hyderabad', '2025-12-05'),
(48, 'Preethi Krishnan', NULL, 'Mumbai', '2025-12-12'),
(49, 'Madhan Devi', NULL, 'Chennai', '2025-12-19'),
(50, 'Gayathri Raj', 'gayathri.50@example.com', 'Coimbatore', '2025-12-26'),
(51, 'Vasanth Kumar', 'arun.1@example.com', 'Madurai', '2026-01-02');

SELECT * FROM customers;

INSERT INTO products (product_id, product_name, category, price, stock_quantity) VALUES

(1, 'Wireless Mouse', 'Electronics', 799.00, 45),
(2, 'Mechanical Keyboard', 'Electronics', 2499.00, 30),
(3, 'USB-C Hub', 'Electronics', 1299.00, 25),
(4, 'Bluetooth Headphones', 'Electronics', 1999.00, 40),
(5, 'Laptop Stand', 'Electronics', 999.00, 35),
(6, '27-inch Monitor', 'Electronics', 14500.00, 12),
(7, 'Webcam HD', 'Electronics', 1850.00, 20),
(8, 'Power Bank 20000mAh', 'Electronics', 1499.00, 50),
(9, 'Cotton T-Shirt', 'Fashion', 599.00, 80),
(10, 'Denim Jeans', 'Fashion', 1499.00, 60),
(11, 'Running Shoes', 'Fashion', 2999.00, 35),
(12, 'Casual Sneakers', 'Fashion', 2199.00, 40),
(13, 'Leather Wallet', 'Fashion', 899.00, 55),
(14, 'Backpack 30L', 'Fashion', 1299.00, 45),
(15, 'Sunglasses', 'Fashion', 799.00, 70),
(16, 'Sports Cap', 'Fashion', 399.00, 90),
(17, 'Stainless Water Bottle', 'Home & Kitchen', 649.00, 65),
(18, 'Non-Stick Frying Pan', 'Home & Kitchen', 1199.00, 30),
(19, 'Electric Kettle', 'Home & Kitchen', 1399.00, 25),
(20, 'Coffee Mug Set', 'Home & Kitchen', 499.00, 50),
(21, 'LED Desk Lamp', 'Home & Kitchen', 899.00, 40),
(22, 'Bedsheet Cotton', 'Home & Kitchen', 1099.00, 35),
(23, 'Lunch Box Steel', 'Home & Kitchen', 549.00, 60),
(24, 'Air Fryer 4L', 'Home & Kitchen', 4999.00, 15),
(25, 'SQL Fundamentals Book', 'Books', 450.00, 40),
(26, 'Data Engineering Guide', 'Books', 750.00, 30),
(27, 'Python for Data Science', 'Books', 650.00, 35),
(28, 'System Design Handbook', 'Books', 850.00, 20),
(29, 'Clean Code', 'Books', 699.00, 25),
(30, 'Atomic Habits', 'Books', 399.00, 50),
(31, 'Smart Watch Lite', 'Electronics', 2999.00, -5);

SELECT * FROM products;

SET FOREIGN_KEY_CHECKS = 0;
INSERT INTO orders(order_id, customer_id, order_date, order_status, total_amount) VALUES
(1, 1, '2026-06-02', 'Delivered', 1798.00),
(2, 2, '2026-06-04', 'Delivered', 5997.00),
(3, 3, '2026-06-06', 'Delivered', 5798.00),
(4, 4, '2026-06-07', 'Delivered', 1198.00),
(5, 5, '2026-06-09', 'Delivered', 4497.00),
(6, 6, '2026-06-11', 'Delivered', 2498.00),
(7, 7, '2026-06-13', 'Delivered', 9998.00),
(8, 8, '2026-06-14', 'Delivered', 5997.00),
(9, 9, '2026-06-16', 'Delivered', 6098.00),
(10, 10, '2026-06-18', 'Delivered', 1398.00),
(11, 1, '2026-06-19', 'Delivered', 3597.00),
(12, 2, '2026-06-21', 'Delivered', 2698.00),
(13, 3, '2026-06-23', 'Delivered', 2598.00),
(14, 4, '2026-06-25', 'Delivered', 7497.00),
(15, 5, '2026-06-26', 'Delivered', 2098.00),
(16, 6, '2026-06-28', 'Delivered', 3700.00),
(17, 7, '2026-06-30', 'Delivered', 4497.00),
(18, 8, '2026-07-01', 'Delivered', 1148.00),
(19, 9, '2026-07-03', 'Delivered', 1598.00),
(20, 10, '2026-07-05', 'Delivered', 3597.00),
(21, 1, '2026-07-07', 'Delivered', 2399.00),
(22, 2, '2026-07-08', 'Delivered', 1798.00),
(23, 3, '2026-07-10', 'Delivered', 1647.00),
(24, 4, '2026-07-12', 'Delivered', 2498.00),
(25, 5, '2026-07-13', 'Delivered', 2998.00),
(26, 6, '2026-07-15', 'Delivered', 2397.00),
(27, 7, '2026-07-17', 'Delivered', 1998.00),
(28, 8, '2026-07-19', 'Delivered', 1500.00),
(29, 9, '2026-07-20', 'Delivered', 2550.00),
(30, 10, '2026-07-22', 'Delivered', 1249.00),
(31, 1, '2026-07-24', 'Delivered', 1500.00),
(32, 2, '2026-07-25', 'Delivered', 43500.00),
(33, 3, '2026-07-27', 'Delivered', 1848.00),
(34, 4, '2026-07-29', 'Delivered', 5998.00),
(35, 5, '2026-07-31', 'Delivered', 1797.00),
(36, 6, '2026-08-01', 'Delivered', 2849.00),
(37, 7, '2026-08-03', 'Delivered', 900.00),
(38, 8, '2026-08-05', 'Delivered', 8997.00),
(39, 9, '2026-08-06', 'Delivered', 3298.00),
(40, 10, '2026-08-08', 'Delivered', 1798.00),
(41, 1, '2026-08-10', 'Delivered', 5997.00),
(42, 2, '2026-08-12', 'Delivered', 3049.00),
(43, 3, '2026-08-13', 'Delivered', 4398.00),
(44, 4, '2026-08-15', 'Delivered', 1497.00),
(45, 5, '2026-08-17', 'Delivered', 1349.00),
(46, 11, '2026-08-18', 'Delivered', 4998.00),
(47, 12, '2026-08-20', 'Delivered', 14997.00),
(48, 13, '2026-08-22', 'Delivered', 1998.00),
(49, 14, '2026-08-24', 'Delivered', 3998.00),
(50, 15, '2026-08-25', 'Delivered', 1197.00),
(51, 16, '2026-08-27', 'Delivered', 2198.00),
(52, 17, '2026-08-29', 'Delivered', 2398.00),
(53, 18, '2026-08-30', 'Delivered', 4497.00),
(54, 19, '2026-09-01', 'Delivered', 1549.00),
(55, 20, '2026-09-03', 'Delivered', 998.00),
(56, 21, '2026-09-05', 'Delivered', 2097.00),
(57, 22, '2026-09-06', 'Delivered', 3049.00),
(58, 23, '2026-09-08', 'Delivered', 2798.00),
(59, 24, '2026-09-10', 'Delivered', 5550.00),
(60, 25, '2026-09-11', 'Delivered', 1848.00),
(61, 26, '2026-09-13', 'Delivered', 4998.00),
(62, 27, '2026-09-15', 'Delivered', 3297.00),
(63, 28, '2026-09-17', 'Delivered', 1949.00),
(64, 29, '2026-09-18', 'Delivered', 2998.00),
(65, 30, '2026-09-20', 'Delivered', 3897.00),
(66, 31, '2026-09-22', 'Delivered', 2349.00),
(67, 32, '2026-09-23', 'Delivered', 1700.00),
(68, 33, '2026-09-25', 'Delivered', 5997.00),
(69, 34, '2026-09-27', 'Delivered', 1498.00),
(70, 35, '2026-09-29', 'Delivered', 1598.00),
(71, 36, '2026-09-30', 'Delivered', 2697.00),
(72, 37, '2026-10-02', 'Delivered', 2849.00),
(73, 38, '2026-10-04', 'Delivered', 29000.00),
(74, 39, '2026-10-05', 'Delivered', 6597.00),
(75, 40, '2026-10-07', 'Delivered', 4049.00),
(76, 41, '2026-10-09', 'Delivered', 2198.00),
(77, 42, '2026-10-11', 'Delivered', 1797.00),
(78, 43, '2026-10-12', 'Delivered', 948.00),
(79, 44, '2026-10-14', 'Delivered', 2198.00),
(80, 45, '2026-10-16', 'Delivered', 2697.00),
(81, 46, '2026-10-17', 'Delivered', 1798.00),
(82, 47, '2026-10-19', 'Delivered', 1798.00),
(83, 48, '2026-10-21', 'Delivered', 43500.00),
(84, 11, '2026-10-23', 'Delivered', 6198.00),
(85, 12, '2026-10-24', 'Delivered', 2998.00),
(86, 13, '2026-10-26', 'Delivered', 43500.00),
(87, 14, '2026-10-28', 'Delivered', 1698.00),
(88, 15, '2026-10-29', 'Delivered', 1198.00),
(89, 16, '2026-10-31', 'Delivered', 1197.00),
(90, 17, '2026-11-02', 'Delivered', 1448.00),
(91, 18, '2026-11-15', 'Processing', 2398.00),
(92, 19, '2026-11-15', 'Processing', 4497.00),
(93, 20, '2026-11-15', 'Processing', 4098.00),
(94, 21, '2026-11-09', 'Delivered', 1300.00),
(95, 22, '2026-11-10', 'Pending', 1350.00),
(96, 23, '2026-11-12', 'Pending', 2949.00),
(97, 24, '2026-11-14', 'Cancelled', 2998.00),
(98, 25, '2026-11-16', 'Cancelled', 1950.00),
(99, 26, '2026-11-17', 'Pending', 3249.00),
(100, 27, '2026-11-19', 'Pending', 5998.00),
(101, 999, '2026-11-26', 'Pending', 1500.00);
SET FOREIGN_KEY_CHECKS = 1;
SELECT * FROM orders;

INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES
(1, 1, 5, 1, 999.00),
(2, 1, 1, 1, 799.00),
(3, 2, 4, 3, 1999.00),
(4, 3, 1, 1, 799.00),
(5, 3, 24, 1, 4999.00),
(6, 4, 9, 2, 599.00),
(7, 91, 12, 1, 2199.00),
(8, 97, 10, 2, 1499.00);
SELECT * FROM order_items;

INSERT INTO payments (payment_id, order_id, payment_date, payment_mode, payment_status) VALUES
(1, 1, '2026-06-02', 'UPI', 'Completed'),
(2, 2, '2026-06-04', 'Credit Card', 'Completed'),
(3, 3, '2026-06-06', 'Debit Card', 'Completed'),
(4, 4, '2026-06-07', 'Net Banking', 'Completed'),
(5, 91, '2026-11-15', 'Debit Card', 'Completed'),
(6, 95, '2026-11-10', 'UPI', 'Failed'),
(7, 97, '2026-11-14', 'Credit Card', 'Completed');
SELECT * FROM payments;

INSERT INTO delivery (delivery_id, order_id, delivery_date, delivery_status) VALUES
(1, 1, '2026-06-05', 'Delivered'),
(2, 2, '2026-06-07', 'Delivered'),
(3, 3, '2026-06-09', 'Delivered'),
(4, 4, '2026-06-10', 'Delivered'),
(5, 91, NULL, 'Pending'),
(6, 95, NULL, 'Not Dispatched'),
(7, 97, NULL, 'Cancelled');
SELECT * FROM delivery;


-- TASK 3: DATA CLEANING & VALIDATION

-- 1. Identify duplicate customer email addresses
SELECT email, count(*) as duplicate_count
FROM customers
WHERE email IS NOT NULL
GROUP BY email 
HAVING COUNT(*) >1;


-- 2. Identify orders without valid customer records
SELECT o.order_id, o.customer_id, o.order_date, o.total_amount
FROM Orders o
LEFT JOIN Customers c ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL;

-- 3. Find orders with missing payment details
SELECT o.order_id, o.customer_id, o.order_date, o.order_status, o.total_amount
FROM Orders o
LEFT JOIN Payments p ON o.order_id = p.order_id
WHERE p.payment_id IS NULL;

-- 4. Identify products with negative stock quantities
SELECT product_id, product_name, category, stock_quantity
FROM Products
WHERE stock_quantity < 0;

-- 5. Find orders with incorrect total amounts
SELECT 
    o.order_id,
    o.total_amount AS recorded_total,
    COALESCE(SUM(oi.quantity * oi.unit_price), 0) AS calculated_total
FROM Orders o
LEFT JOIN Order_Items oi ON o.order_id = oi.order_id
GROUP BY o.order_id, o.total_amount
HAVING o.total_amount <> calculated_total;

-- 6. Identify customers with missing email addresses
SELECT customer_id, customer_name, city, registration_date
FROM Customers
WHERE email IS NULL OR TRIM(email) = '';

-- TASK 4: SQL TRANSFORMATIONS

-- 1. Calculate the total order amount for each customer
SELECT 
    c.customer_id,
    c.customer_name,
    COALESCE(SUM(o.total_amount), 0) AS total_spent
FROM Customers c
LEFT JOIN Orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spent DESC;

-- 2. Categorize customers based on their total purchase amount
SELECT 
    c.customer_id,
    c.customer_name,
    COALESCE(SUM(o.total_amount), 0) AS total_spent,
    CASE
        WHEN COALESCE(SUM(o.total_amount), 0) >= 15000 THEN 'High Value'
        WHEN COALESCE(SUM(o.total_amount), 0) >= 5000 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS customer_tier
FROM Customers c
LEFT JOIN Orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name;

-- 3. Calculate monthly sales
SELECT 
    DATE_FORMAT(order_date, '%Y-%m') AS sales_month,
    COUNT(order_id) AS total_orders,
    SUM(total_amount) AS monthly_revenue
FROM Orders
WHERE order_status <> 'Cancelled'
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY sales_month;


-- 4. Find the top 5 selling products (by quantity sold)
SELECT 
    p.product_id,
    p.product_name,
    SUM(oi.quantity) AS total_units_sold
FROM Products p
JOIN Order_Items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_units_sold DESC
LIMIT 5;


-- 5. Calculate product-wise revenue
SELECT 
    p.product_id,
    p.product_name,
    p.category,
    COALESCE(SUM(oi.quantity * oi.unit_price), 0) AS product_revenue
FROM Products p
LEFT JOIN Order_Items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name, p.category
ORDER BY product_revenue DESC;

-- 6. Identify customers who have never placed an order
SELECT c.customer_id, c.customer_name, c.email, c.city
FROM Customers c
LEFT JOIN Orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

-- 7. Find customers who placed more than 3 orders
SELECT 
    c.customer_id,
    c.customer_name,
    COUNT(o.order_id) AS order_count
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(o.order_id) > 3
ORDER BY order_count DESC;

-- 8. Calculate the average order value
SELECT ROUND(AVG(total_amount), 2) AS average_order_value
FROM Orders
WHERE order_status <> 'Cancelled';

-- TASK 5: ADVANCED SQL


-- 1. Use CTE to calculate customer purchase summaries
WITH CustomerSummary AS (
    SELECT 
        c.customer_id,
        c.customer_name,
        COUNT(o.order_id) AS total_orders,
        IFNULL(SUM(o.total_amount), 0) AS total_spent
    FROM customers c
    LEFT JOIN orders o ON c.customer_id = o.customer_id
    GROUP BY c.customer_id, c.customer_name
)
SELECT * FROM CustomerSummary
ORDER BY total_spent DESC;


-- 2. Use Recursive CTE to generate date sequences (example: 10 days in Nov 2026)
WITH RECURSIVE DateSeries AS (
    SELECT DATE('2026-11-01') AS dt
    UNION ALL
    SELECT DATE_ADD(dt, INTERVAL 1 DAY)
    FROM DateSeries
    WHERE dt < '2026-11-10'
)
SELECT dt AS calendar_date
FROM DateSeries;

-- 3. Use Window Functions to rank products based on revenue
USE ecommerce_db;

WITH ProductRevenue AS (
    SELECT 
        p.product_id,
        p.product_name,
        p.category,
        IFNULL(SUM(oi.quantity * oi.unit_price), 0) AS revenue
    FROM products p
    LEFT JOIN order_items oi ON p.product_id = oi.product_id
    GROUP BY p.product_id, p.product_name, p.category
)
SELECT 
    product_id,
    product_name,
    category,
    revenue,
    RANK() OVER (ORDER BY revenue DESC) AS revenue_rank
FROM ProductRevenue;

-- 4. Use CASE WHEN to categorize orders
SELECT 
    order_id,
    order_date,
    total_amount,
    CASE
        WHEN total_amount >= 10000 THEN 'Large Order'
        WHEN total_amount >= 3000 THEN 'Medium Order'
        ELSE 'Small Order'
    END AS order_size
FROM Orders;

-- 5. Stored Procedures to insert and update orders
DELIMITER //
CREATE PROCEDURE InsertOrder (
    IN p_order_id INT,
    IN p_customer_id INT,
    IN p_order_date DATE,
    IN p_order_status VARCHAR(30),
    IN p_total_amount DECIMAL(10, 2)
)
BEGIN
    INSERT INTO Orders (order_id, customer_id, order_date, order_status, total_amount)
    VALUES (p_order_id, p_customer_id, p_order_date, p_order_status, p_total_amount);
END //

CREATE PROCEDURE UpdateOrderStatus (
    IN p_order_id INT,
    IN p_new_status VARCHAR(30)
)
BEGIN
    UPDATE Orders
    SET order_status = p_new_status
    WHERE order_id = p_order_id;
END //
DELIMITER ;

-- 6. Create Trigger to maintain product stock after an order item is inserted
DELIMITER //
CREATE TRIGGER trg_reduce_stock_after_order
AFTER INSERT ON Order_Items
FOR EACH ROW
BEGIN
    UPDATE Products
    SET stock_quantity = stock_quantity - NEW.quantity
    WHERE product_id = NEW.product_id;
END //
DELIMITER ;

-- 7. Use Transactions to manage order and payment operations
START TRANSACTION;
INSERT INTO Orders (order_id, customer_id, order_date, order_status, total_amount)
VALUES (106, 1, '2026-12-01', 'Processing', 1999.00);
INSERT INTO Payments (payment_id, order_id, payment_date, payment_mode, payment_status)
VALUES (104, 106, '2026-12-01', 'UPI', 'Completed');
COMMIT;

-- 8. Use Indexes to improve query performance
CREATE INDEX idx_orders_customer_id ON Orders(customer_id);
CREATE INDEX idx_orders_order_date ON Orders(order_date);
CREATE INDEX idx_order_items_product_id ON Order_Items(product_id);

-- 9. Use EXPLAIN to analyze query execution plans
EXPLAIN SELECT o.order_id, c.customer_name, o.total_amount
FROM Orders o
JOIN Customers c ON o.customer_id = c.customer_id
WHERE o.order_date >= '2026-10-01';


-- TASK 6: DATA ENGINEERING SCENARIOS

-- 1. A customer places an order but payment fails. Identify such orders.
SELECT o.order_id, o.customer_id, o.order_date, o.total_amount, p.payment_status
FROM Orders o
JOIN Payments p ON o.order_id = p.order_id
WHERE p.payment_status = 'Failed';

-- 2. An order is cancelled after payment. Identify refund-related records.
SELECT o.order_id, o.customer_id, o.order_status, p.payment_id, p.payment_status, o.total_amount AS refund_amount
FROM Orders o
JOIN Payments p ON o.order_id = p.order_id
WHERE o.order_status = 'Cancelled' AND p.payment_status = 'Completed';

-- 3. Product stock becomes negative. Find and correct the issue.
SELECT product_id, product_name, stock_quantity FROM Products WHERE stock_quantity < 0;
-- Fix negative stock to 0:
SET SQL_SAFE_UPDATES = 0;
UPDATE Products SET stock_quantity = 0 WHERE stock_quantity < 0;
SET SQL_SAFE_UPDATES = 1;

-- 4. An order total does not match the order items. Identify mismatches.
SELECT 
    o.order_id,
    o.total_amount AS recorded_total,
    COALESCE(SUM(oi.quantity * oi.unit_price), 0) AS items_total
FROM Orders o
LEFT JOIN Order_Items oi ON o.order_id = oi.order_id
GROUP BY o.order_id, o.total_amount
HAVING o.total_amount <> items_total;

-- 5. A customer email is duplicated. Identify duplicate records.
SELECT customer_id, customer_name, email
FROM Customers
WHERE email IN (
    SELECT email FROM Customers WHERE email IS NOT NULL GROUP BY email HAVING COUNT(*) > 1
);

-- 6. A delivery is pending for more than 5 days. Identify delayed deliveries.
SELECT 
    d.delivery_id,
    o.order_id,
    o.order_date,
    d.delivery_status,
    DATEDIFF(CURDATE(), o.order_date) AS days_pending
FROM Delivery d
JOIN Orders o ON d.order_id = o.order_id
WHERE d.delivery_status = 'Pending'
  AND DATEDIFF(CURDATE(), o.order_date) > 5;

-- 7. Find orders that exist without corresponding order items.
SELECT o.order_id, o.customer_id, o.order_date, o.total_amount
FROM Orders o
LEFT JOIN Order_Items oi ON o.order_id = oi.order_id
WHERE oi.item_id IS NULL;

-- 8. Identify incomplete transactions and maintain data consistency.
SELECT 
    o.order_id,
    o.order_status,
    p.payment_status,
    d.delivery_status
FROM Orders o
LEFT JOIN Payments p ON o.order_id = p.order_id
LEFT JOIN Delivery d ON o.order_id = d.order_id
WHERE p.payment_id IS NULL OR p.payment_status <> 'Completed';







































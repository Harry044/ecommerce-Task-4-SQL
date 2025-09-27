-- ===============================================
-- DATABASE: ecommerce_db
-- PURPOSE: Sample E-commerce DB with 2 tables (customers, orders)
-- Includes queries, views, indexes with comments
-- ===============================================

-- 1️⃣ Create the database
CREATE DATABASE IF NOT EXISTS ecommerce_db;
USE ecommerce_db;

-- 2️⃣ Create 'customers' table
CREATE TABLE IF NOT EXISTS customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    city VARCHAR(50),
    state VARCHAR(50),
    country VARCHAR(50),
    signup_date DATE
);

-- 3️⃣ Insert sample data into 'customers' table (~20 rows)
INSERT INTO customers (first_name, last_name, email, city, state, country, signup_date) VALUES
('Amit', 'Sharma', 'amit.sharma@email.com', 'Delhi', 'Delhi', 'India', '2023-01-05'),
('Riya', 'Kapoor', 'riya.kapoor@email.com', 'Mumbai', 'Maharashtra', 'India', '2023-02-12'),
('Sahil', 'Mehta', 'sahil.mehta@email.com', 'Bangalore', 'Karnataka', 'India', '2023-03-20'),
('Neha', 'Gupta', 'neha.gupta@email.com', 'Chennai', 'Tamil Nadu', 'India', '2023-01-30'),
('Karan', 'Verma', 'karan.verma@email.com', 'Hyderabad', 'Telangana', 'India', '2023-02-15'),
('Pooja', 'Singh', 'pooja.singh@email.com', 'Pune', 'Maharashtra', 'India', '2023-03-05'),
('Rohit', 'Kumar', 'rohit.kumar@email.com', 'Jaipur', 'Rajasthan', 'India', '2023-01-25'),
('Ananya', 'Rao', 'ananya.rao@email.com', 'Kolkata', 'West Bengal', 'India', '2023-03-10'),
('Vikram', 'Jain', 'vikram.jain@email.com', 'Ahmedabad', 'Gujarat', 'India', '2023-02-28'),
('Sneha', 'Patel', 'sneha.patel@email.com', 'Surat', 'Gujarat', 'India', '2023-03-18'),
('Aditya', 'Malhotra', 'aditya.malhotra@email.com', 'Delhi', 'Delhi', 'India', '2023-01-12'),
('Isha', 'Chopra', 'isha.chopra@email.com', 'Mumbai', 'Maharashtra', 'India', '2023-02-20'),
('Manish', 'Shah', 'manish.shah@email.com', 'Bangalore', 'Karnataka', 'India', '2023-03-08'),
('Tanya', 'Verma', 'tanya.verma@email.com', 'Chennai', 'Tamil Nadu', 'India', '2023-01-28'),
('Raghav', 'Gupta', 'raghav.gupta@email.com', 'Hyderabad', 'Telangana', 'India', '2023-02-18'),
('Sana', 'Kaur', 'sana.kaur@email.com', 'Pune', 'Maharashtra', 'India', '2023-03-02'),
('Vivek', 'Mehra', 'vivek.mehra@email.com', 'Jaipur', 'Rajasthan', 'India', '2023-01-22'),
('Alisha', 'Singh', 'alisha.singh@email.com', 'Kolkata', 'West Bengal', 'India', '2023-03-12'),
('Rohan', 'Sharma', 'rohan.sharma@email.com', 'Ahmedabad', 'Gujarat', 'India', '2023-02-25'),
('Priya', 'Chawla', 'priya.chawla@email.com', 'Surat', 'Gujarat', 'India', '2023-03-15');

-- 4️⃣ Create 'orders' table
CREATE TABLE IF NOT EXISTS orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    product_name VARCHAR(50),
    category VARCHAR(30),
    quantity INT,
    price DECIMAL(10,2),
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- 5️⃣ Insert sample data into 'orders' table (~30 rows, mixed categories)
INSERT INTO orders (customer_id, product_name, category, quantity, price, order_date) VALUES
(1, 'Laptop', 'Electronics', 1, 55000.00, '2023-03-01'),
(2, 'Smartphone', 'Electronics', 2, 35000.00, '2023-03-05'),
(3, 'T-shirt', 'Fashion', 3, 1200.00, '2023-03-08'),
(4, 'Jeans', 'Fashion', 2, 2200.00, '2023-03-10'),
(5, 'Blender', 'Home', 1, 2500.00, '2023-03-12'),
(6, 'Chair', 'Home', 2, 3500.00, '2023-03-15'),
(7, 'Rice', 'Grocery', 5, 2500.00, '2023-03-18'),
(8, 'Milk', 'Grocery', 10, 500.00, '2023-03-20'),
(9, 'Headphones', 'Electronics', 1, 2000.00, '2023-03-22'),
(10, 'Sneakers', 'Fashion', 1, 3200.00, '2023-03-25'),
(11, 'Lamp', 'Home', 2, 1800.00, '2023-03-28'),
(12, 'Snacks', 'Grocery', 3, 450.00, '2023-03-30'),
(13, 'Laptop', 'Electronics', 1, 60000.00, '2023-03-02'),
(14, 'T-shirt', 'Fashion', 2, 1000.00, '2023-03-06'),
(15, 'Chair', 'Home', 1, 3500.00, '2023-03-09'),
(16, 'Milk', 'Grocery', 6, 300.00, '2023-03-11'),
(17, 'Smartphone', 'Electronics', 1, 40000.00, '2023-03-13'),
(18, 'Jeans', 'Fashion', 1, 1500.00, '2023-03-16'),
(19, 'Blender', 'Home', 2, 2600.00, '2023-03-19'),
(20, 'Rice', 'Grocery', 4, 2000.00, '2023-03-21'),
(21, 'Headphones', 'Electronics', 2, 1800.00, '2023-03-23'),
(22, 'Sneakers', 'Fashion', 2, 3000.00, '2023-03-26'),
(23, 'Lamp', 'Home', 1, 2000.00, '2023-03-29'),
(24, 'Snacks', 'Grocery', 5, 600.00, '2023-03-31'),
(25, 'Laptop', 'Electronics', 1, 58000.00, '2023-03-04'),
(26, 'T-shirt', 'Fashion', 3, 1100.00, '2023-03-07'),
(27, 'Chair', 'Home', 1, 3200.00, '2023-03-14'),
(28, 'Milk', 'Grocery', 8, 400.00, '2023-03-17'),
(29, 'Smartphone', 'Electronics', 1, 37000.00, '2023-03-24'),
(30, 'Jeans', 'Fashion', 2, 2000.00, '2023-03-27');

-- 6️⃣ Sample Queries with Comments

-- SELECT all customers
SELECT * FROM customers;

-- SELECT specific columns with WHERE filter
SELECT first_name, last_name, city FROM customers
WHERE state='Maharashtra';

-- ORDER BY example
SELECT first_name, last_name, signup_date FROM customers
ORDER BY signup_date DESC;

-- GROUP BY + SUM example: total sales per category
SELECT category, SUM(quantity * price) AS total_sales
FROM orders
GROUP BY category;

-- GROUP BY + AVG example: average price per product
SELECT product_name, AVG(price) AS avg_price
FROM orders
GROUP BY product_name;

-- INNER JOIN: customer info + orders
SELECT c.first_name, c.last_name, o.product_name, o.quantity, o.price
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id;

-- LEFT JOIN: all customers + orders (including customers with no orders)
SELECT c.first_name, c.last_name, o.product_name, o.quantity
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id;

-- Subquery: customers who bought 'Laptop'
SELECT first_name, last_name FROM customers
WHERE customer_id IN (
    SELECT customer_id FROM orders WHERE product_name='Laptop'
);

-- VIEW creation: view of total sales per customer
CREATE OR REPLACE VIEW customer_sales AS
SELECT c.customer_id, c.first_name, c.last_name, SUM(o.quantity * o.price) AS total_spent
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name;

-- SELECT from VIEW
SELECT * FROM customer_sales;

-- INDEX creation: speed up lookup by email
CREATE INDEX idx_customers_email ON customers(email);

-- ===============================================
-- End of ecommerce_task.sql
-- ===============================================

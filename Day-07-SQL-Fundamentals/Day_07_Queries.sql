CREATE DATABASE Day7_SQL;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(50),
    age INT,
    email VARCHAR(100)
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    category VARCHAR(50),
    price DECIMAL(10,2),
    stock INT
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    quantity INT,
    order_date DATE,
    status VARCHAR(20),

    FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id),

    FOREIGN KEY (product_id)
    REFERENCES products(product_id)
);
#Insert Sample Data
#Insert Customer
INSERT INTO customers VALUES
(1, 'Amit', 'Pune', 25, 'amit@gmail.com'),
(2, 'Priya', 'Mumbai', 22, 'priya@gmail.com'),
(3, 'Rahul', 'Pune', 30, 'rahul@gmail.com'),
(4, 'Sneha', 'Nashik', 28, 'sneha@gmail.com'),
(5, 'Rohan', 'Mumbai', 35, 'rohan@gmail.com'),
(6, 'Neha', 'Pune', 24, 'neha@gmail.com');

#Insert Products
INSERT INTO products VALUES
(101, 'Laptop', 'Electronics', 55000, 10),
(102, 'Mobile', 'Electronics', 25000, 20),
(103, 'Keyboard', 'Accessories', 1500, 50),
(104, 'Mouse', 'Accessories', 800, 40),
(105, 'Chair', 'Furniture', 5000, 15),
(106, 'Table', 'Furniture', 8000, 8);

#Insert Orders
INSERT INTO orders VALUES
(1001, 1, 101, 1, '2026-01-10', 'Completed'),
(1002, 2, 102, 2, '2026-01-12', 'Completed'),
(1003, 3, 103, 3, '2026-01-15', 'Pending'),
(1004, 4, 104, 2, '2026-01-18', 'Completed'),
(1005, 1, 105, 1, '2026-01-20', 'Pending'),
(1006, 5, 106, 1, '2026-01-22', 'Completed'),
(1007, 6, 102, 1, '2026-01-25', 'Cancelled'),
(1008, 2, 101, 1, '2026-01-28', 'Completed');

#Performing 20 Queries
#Query 1:Display all coutomers
SELECT * FROM customers;

#Query 2:Display all products
SELECT * FROM products;

#Query 3:Display all orders
SELECT * FROM orders;

#Query 4:Display customer names and cities
SELECT customer_name, city
FROM customers;

#Query 5:Find customers from pune
SELECT *
FROM customers
WHERE city = 'Pune';

#Query 6:Find customers older than 25
SELECT *
FROM customers
WHERE age > 25;

#Query 7:Find products costing more than Rs.5000
SELECT *
FROM products
WHERE price > 5000;

#Query 8:Find products with stock less than 20
SELECT *
FROM products
WHERE stock < 20;

#Query 9:Display customers in ascending order of age
SELECT *
FROM customers
ORDER BY age ASC;

#Query 10:Display products from highest to lowest price
SELECT *
FROM products
ORDER BY price DESC;

#Query 11:Display unique cities
SELECT DISTINCT city
FROM customers;

#Query 12:Display unique product categories
SELECT DISTINCT category
FROM products;

#Query 13:Count customers in each city
SELECT city, COUNT(*) AS total_customers
FROM customers
GROUP BY city;

#Query 14:Find the total stock in each category
SELECT category, SUM(stock) AS total_stock
FROM products
GROUP BY category;

#Query 15:Count orders by status
SELECT status, COUNT(*) AS total_orders
FROM orders
GROUP BY status;

#Query 16:Find cities having more than one customer
SELECT city, COUNT(*) AS total_customers
FROM customers
GROUP BY city
HAVING COUNT(*) > 1;

#Query 17:Find product categories having average price greater than ₹5,000
SELECT category, AVG(price) AS average_price
FROM products
GROUP BY category
HAVING AVG(price) > 5000;

#Query 18:Categorize customers according to age
SELECT customer_name, age,
CASE
    WHEN age < 25 THEN 'Young'
    WHEN age <= 30 THEN 'Adult'
    ELSE 'Senior'
END AS age_category
FROM customers;

#Query 19:Categorize products according to price
SELECT product_name, price,
CASE
    WHEN price < 1000 THEN 'Low Price'
    WHEN price <= 10000 THEN 'Medium Price'
    ELSE 'High Price'
END AS price_category
FROM products;

#Query 20:Find the total number of customers
SELECT COUNT(*) AS total_customers
FROM customers;

#Query 21: Find the most expensive product
SELECT *
FROM products
ORDER BY price DESC
LIMIT 1;

#Query 22: Find the total quantity ordered
SELECT SUM(quantity) AS total_quantity
FROM orders;

#Query 23:Find completed orders
SELECT *
FROM orders
WHERE status = 'Completed';
CREATE DATABASE day8_advanced_sql;

#Step 1:Create Tables
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    city VARCHAR(50)
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10,2) NOT NULL
);


CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    quantity INT NOT NULL,
    order_date DATE NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    department VARCHAR(50),
    salary DECIMAL(10,2) NOT NULL
);

#Step 2:Insert Sample data
INSERT INTO customers VALUES
(1, 'Aarav', 'Pune'),
(2, 'Diya', 'Mumbai'),
(3, 'Kabir', 'Pune'),
(4, 'Meera', 'Nashik'),
(5, 'Rohan', 'Mumbai'),
(6, 'Ira', 'Pune');

INSERT INTO products VALUES
(101, 'Laptop', 'Electronics', 55000),
(102, 'Smartphone', 'Electronics', 25000),
(103, 'Headphones', 'Electronics', 3000),
(104, 'Office Chair', 'Furniture', 7000),
(105, 'Study Desk', 'Furniture', 12000),
(106, 'Notebook', 'Stationery', 100),
(107, 'Pen Pack', 'Stationery', 200);

INSERT INTO orders VALUES
(1001, 1, 101, 1, '2026-01-10'),
(1002, 2, 102, 2, '2026-01-15'),
(1003, 3, 104, 1, '2026-02-03'),
(1004, 1, 103, 2, '2026-02-18'),
(1005, 4, 105, 1, '2026-03-05'),
(1006, 5, 106, 10, '2026-03-20'),
(1007, 2, 101, 1, '2026-04-02'),
(1008, 3, 102, 1, '2026-04-12'),
(1009, 1, 105, 1, '2026-04-20'),
(1010, 4, 103, 3, '2026-05-08'),
(1011, 5, 107, 5, '2026-05-15'),
(1012, 2, 104, 2, '2026-06-02');

INSERT INTO employees VALUES
(1, 'Anaya', 'IT', 65000),
(2, 'Vikram', 'HR', 45000),
(3, 'Sara', 'IT', 72000),
(4, 'Om', 'Sales', 50000),
(5, 'Ishita', 'Sales', 50000),
(6, 'Nikhil', 'HR', 48000);

#Step 3:Create 20 queries

#Query 1:Top 3 customers
SELECT 
    c.customer_id,
    c.customer_name,
    SUM(o.quantity * p.price) AS total_revenue
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
INNER JOIN products p
    ON o.product_id = p.product_id
GROUP BY 
    c.customer_id,
    c.customer_name
ORDER BY total_revenue DESC
LIMIT 3;

#Query 2:Top 3 products per categoy
WITH ProductRevenue AS (
    SELECT
        p.product_id,
        p.product_name,
        p.category,
        SUM(o.quantity * p.price) AS total_revenue
    FROM products p
    INNER JOIN orders o
        ON p.product_id = o.product_id
    GROUP BY
        p.product_id,
        p.product_name,
        p.category
),
RankedProducts AS (
    SELECT
        product_name,
        category,
        total_revenue,
        ROW_NUMBER() OVER (
            PARTITION BY category
            ORDER BY total_revenue DESC
        ) AS product_rank
    FROM ProductRevenue
)
SELECT
    category,
    product_name,
    total_revenue,
    product_rank
FROM RankedProducts
WHERE product_rank <= 3
ORDER BY category, product_rank;

#Query 3:Customer Ranking
SELECT
    c.customer_id,
    c.customer_name,
    SUM(o.quantity * p.price) AS total_revenue,
    RANK() OVER (
        ORDER BY SUM(o.quantity * p.price) DESC
    ) AS customer_rank
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
INNER JOIN products p
    ON o.product_id = p.product_id
GROUP BY
    c.customer_id,
    c.customer_name;

#Query 4:Monthly Revenue
SELECT
    TO_CHAR(o.order_date, 'YYYY-MM') AS month,
    SUM(o.quantity * p.price) AS monthly_revenue
FROM orders o
JOIN products p
    ON o.product_id = p.product_id
GROUP BY TO_CHAR(o.order_date, 'YYYY-MM')
ORDER BY month;

#Query 5:Previous months revenue
SELECT
    month,
    monthly_revenue,
    LAG(monthly_revenue) OVER (
        ORDER BY month
    ) AS previous_month_revenue
FROM (
    SELECT
        TO_CHAR(o.order_date, 'YYYY-MM') AS month,
        SUM(o.quantity * p.price) AS monthly_revenue
    FROM orders o
    JOIN products p
        ON o.product_id = p.product_id
    GROUP BY TO_CHAR(o.order_date, 'YYYY-MM')
) AS monthly_data
ORDER BY month;

#Query 6:Month-Over-Month growth
WITH monthly_revenue AS (
    SELECT
        TO_CHAR(o.order_date, 'YYYY-MM') AS month,
        SUM(o.quantity * p.price) AS revenue
    FROM orders o
    JOIN products p
        ON o.product_id = p.product_id
    GROUP BY TO_CHAR(o.order_date, 'YYYY-MM')
),
revenue_comparison AS (
    SELECT
        month,
        revenue,
        LAG(revenue) OVER (
            ORDER BY month
        ) AS previous_month_revenue
    FROM monthly_revenue
)
SELECT
    month,
    revenue,
    previous_month_revenue,
    ROUND(
        ((revenue - previous_month_revenue) / 
        NULLIF(previous_month_revenue, 0)) * 100,
        2
    ) AS growth_percentage
FROM revenue_comparison
ORDER BY month;

#Query 7:Employee salary Ranking
SELECT
    employee_id,
    employee_name,
    department,
    salary,
    RANK() OVER (
        ORDER BY salary DESC
    ) AS salary_rank
FROM employees;

#Query 8: ROW_NUMBER: Number each customer's orders by date
SELECT customer_id, order_id, order_date,
       ROW_NUMBER() OVER (
           PARTITION BY customer_id ORDER BY order_date
       ) AS order_number
FROM orders;

#Query 9: Rank customers by revenue using RANK
WITH customer_revenue AS (
    SELECT o.customer_id, SUM(o.quantity * p.price) AS revenue
    FROM orders o
    JOIN products p ON o.product_id = p.product_id
    GROUP BY o.customer_id
)
SELECT c.customer_name, cr.revenue,
       RANK() OVER (ORDER BY cr.revenue DESC) AS customer_rank
FROM customer_revenue cr
JOIN customers c ON c.customer_id = cr.customer_id;

#Query 10: DENSE_RANK Rank employees by salary without ranking gaps
SELECT employee_name, department, salary,
       DENSE_RANK() OVER (ORDER BY salary DESC) AS salary_rank
FROM employees;

#Query 11: Find highest-paid employee in each department
WITH employee_salary_rank AS (
    SELECT employee_name, department, salary,
           ROW_NUMBER() OVER (
               PARTITION BY department ORDER BY salary DESC
           ) AS rn
    FROM employees
)
SELECT employee_name, department, salary
FROM employee_salary_rank
WHERE rn = 1;

#Query 12:Find customers spending more than average customer spending
WITH customer_spending AS (
    SELECT o.customer_id, SUM(o.quantity * p.price) AS spending
    FROM orders o
    JOIN products p ON o.product_id = p.product_id
    GROUP BY o.customer_id
)
SELECT c.customer_name, cs.spending
FROM customer_spending cs
JOIN customers c ON c.customer_id = cs.customer_id
WHERE cs.spending > (SELECT AVG(spending) FROM customer_spending);


#Query 13:LEFT JOIN: Show product units sold, including unsold products
SELECT p.product_name, COALESCE(SUM(o.quantity), 0) AS units_sold
FROM products p
LEFT JOIN orders o ON p.product_id = o.product_id
GROUP BY p.product_id, p.product_name
ORDER BY units_sold DESC;

#Query 14:Window function: Running total of revenue by order date
SELECT o.order_date, o.order_id,
       o.quantity * p.price AS order_revenue,
       SUM(o.quantity * p.price) OVER (
           ORDER BY o.order_date, o.order_id
           ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
       ) AS running_revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id
ORDER BY o.order_date, o.order_id;

#Query 15:INNER JOIN: Display orders with customer names
SELECT o.order_id, c.customer_name, o.order_date
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id;

#Query 16:LEFT JOIN: Display all customers, including customers without orders
SELECT c.customer_name, o.order_id
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id;

#Query 17:JOIN three tables: Display order details and revenue
SELECT o.order_id, c.customer_name, p.product_name,
       o.quantity, p.price, o.quantity * p.price AS revenue
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON o.product_id = p.product_id;

#Query 18:Products costing more than average product price
SELECT product_name, price
FROM products
WHERE price > (SELECT AVG(price) FROM products);

#Query 19:Customers who have placed orders
SELECT customer_name
FROM customers
WHERE customer_id IN (SELECT customer_id FROM orders);

#Query 20:CTE: Calculate total revenue for each customer
WITH customer_revenue AS (
    SELECT o.customer_id, SUM(o.quantity * p.price) AS total_revenue
    FROM orders o
    JOIN products p ON o.product_id = p.product_id
    GROUP BY o.customer_id
)
SELECT c.customer_name, cr.total_revenue
FROM customer_revenue cr
JOIN customers c ON c.customer_id = cr.customer_id
ORDER BY cr.total_revenue DESC;

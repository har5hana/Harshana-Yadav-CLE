

-- 1. OLTP and OLAP

-- Setting up tables to store customers and their orders

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50),
    email VARCHAR(100)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    order_amount DECIMAL(10,2),
    status VARCHAR(30),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- Adding a few customers to test the tables

INSERT INTO customers VALUES
(1, 'Rahul Sharma', 'Pune', 'rahul@gmail.com'),
(2, 'Priya Patel', 'Mumbai', 'priya@gmail.com'),
(3, 'Amit Shah', 'Delhi', 'amit@gmail.com');

-- Adding sample orders for the customers

INSERT INTO orders VALUES
(101, 1, '2026-12-10', 2500, 'Completed'),
(102, 2, '2026-12-11', 1800, 'Pending'),
(103, 1, '2026-12-12', 3200, 'Completed');

-- Taking a look at the orders we added

SELECT * FROM orders;

-- Changing the status of one order

UPDATE orders
SET status = 'Completed'
WHERE order_id = 102;

-- Checking which orders Rahul placed

SELECT *
FROM orders
WHERE customer_id = 1;

-- Now using the data for reporting
-- These queries give a quick view of sales and order activity

-- Finding revenue from completed orders

SELECT SUM(order_amount) AS total_revenue
FROM orders
WHERE status = 'Completed';

-- Counting how many orders are in the table

SELECT COUNT(*) AS total_orders
FROM orders;

-- Seeing how much each customer has spent

SELECT
    c.customer_name,
    SUM(o.order_amount) AS total_spent
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
WHERE o.status = 'Completed'
GROUP BY c.customer_name;

-- Checking sales for each day

SELECT
    order_date,
    SUM(order_amount) AS daily_revenue
FROM orders
WHERE status = 'Completed'
GROUP BY order_date
ORDER BY order_date;

-- 2. Database normalization

-- First, keeping the order and customer details in one table

CREATE TABLE order_details (
    order_id INT,
    customer_name VARCHAR(100),
    customer_city VARCHAR(50),
    product_name VARCHAR(100),
    product_price DECIMAL(10,2),
    quantity INT
);

INSERT INTO order_details VALUES
(101, 'Rahul', 'Pune', 'Laptop', 50000, 1),
(102, 'Rahul', 'Pune', 'Mouse', 800, 2),
(103, 'Priya', 'Mumbai', 'Laptop', 50000, 1);

-- Looking at the data before splitting it up

SELECT * FROM order_details;

-- Separating customer, product and order details into their own tables

CREATE TABLE customer (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50)
);

CREATE TABLE product (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    price DECIMAL(10,2)
);

CREATE TABLE customer_order (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id)
);

CREATE TABLE order_items (
    order_id INT,
    product_id INT,
    quantity INT,
    PRIMARY KEY (order_id, product_id),
    FOREIGN KEY (order_id) REFERENCES customer_order(order_id),
    FOREIGN KEY (product_id) REFERENCES product(product_id)
);

-- Adding the customer records

INSERT INTO customer VALUES
(1, 'Rahul', 'Pune'),
(2, 'Priya', 'Mumbai');

-- Adding the products we want to track

INSERT INTO product VALUES
(101, 'Laptop', 50000),
(102, 'Mouse', 800);

-- Adding a couple of customer orders

INSERT INTO customer_order VALUES
(201, 1, '2026-12-10'),
(202, 2, '2026-12-11');

-- Linking products to the orders they belong to

INSERT INTO order_items VALUES
(201, 101, 1),
(201, 102, 2),
(202, 101, 1);

-- Joining the tables to see the full order details

SELECT
    co.order_id,
    c.customer_name,
    p.product_name,
    p.price,
    oi.quantity
FROM customer_order co
JOIN customer c
    ON co.customer_id = c.customer_id
JOIN order_items oi
    ON co.order_id = oi.order_id
JOIN product p
    ON oi.product_id = p.product_id;

-- 3. Star schema

-- Setting up the customer dimension table

CREATE TABLE dim_customer (
    customer_key INT PRIMARY KEY,
    customer_id INT,
    customer_name VARCHAR(100),
    city VARCHAR(50)
);

-- Setting up the product dimension table

CREATE TABLE dim_product (
    product_key INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

-- Setting up the date dimension table

CREATE TABLE dim_date (
    date_key INT PRIMARY KEY,
    full_date DATE,
    month_name VARCHAR(20),
    year INT
);

-- Creating the fact table to store sales numbers

CREATE TABLE fact_sales (
    sales_id INT PRIMARY KEY,
    customer_key INT,
    product_key INT,
    date_key INT,
    quantity INT,
    total_amount DECIMAL(10,2),

    FOREIGN KEY (customer_key)
        REFERENCES dim_customer(customer_key),

    FOREIGN KEY (product_key)
        REFERENCES dim_product(product_key),

    FOREIGN KEY (date_key)
        REFERENCES dim_date(date_key)
);

-- Adding customers to the dimension table

INSERT INTO dim_customer VALUES
(1, 101, 'Rahul', 'Pune'),
(2, 102, 'Priya', 'Mumbai');

-- Adding products to the dimension table

INSERT INTO dim_product VALUES
(1, 'Laptop', 'Electronics', 50000),
(2, 'Mouse', 'Accessories', 800);

-- Adding the dates used in the sales data

INSERT INTO dim_date VALUES
(20261210, '2026-12-10', 'December', 2026),
(20261211, '2026-12-11', 'December', 2026);

-- Adding a few sales transactions

INSERT INTO fact_sales VALUES
(1, 1, 1, 20261210, 1, 50000),
(2, 1, 2, 20261210, 2, 1600),
(3, 2, 1, 20261211, 1, 50000);

-- Calculating the total revenue

SELECT SUM(total_amount) AS total_revenue
FROM fact_sales;

-- Finding revenue for each product

SELECT
    p.product_name,
    SUM(f.total_amount) AS revenue
FROM fact_sales f
JOIN dim_product p
    ON f.product_key = p.product_key
GROUP BY p.product_name;

-- Finding total spending for each customer

SELECT
    c.customer_name,
    SUM(f.total_amount) AS total_spent
FROM fact_sales f
JOIN dim_customer c
    ON f.customer_key = c.customer_key
GROUP BY c.customer_name;

-- Summarising sales by month

SELECT
    d.month_name,
    d.year,
    SUM(f.total_amount) AS monthly_revenue
FROM fact_sales f
JOIN dim_date d
    ON f.date_key = d.date_key
GROUP BY d.month_name, d.year;

-- 4. Fact tables and dimension tables

-- Setting up a table for employee details

CREATE TABLE dim_employee (
    employee_key INT PRIMARY KEY,
    employee_id INT,
    employee_name VARCHAR(100),
    department VARCHAR(50),
    city VARCHAR(50)
);

-- Adding a few employee records

INSERT INTO dim_employee VALUES
(1, 501, 'Aarav', 'Sales', 'Pune'),
(2, 502, 'Neha', 'Marketing', 'Mumbai'),
(3, 503, 'Rohan', 'Sales', 'Delhi');

-- Creating a table for each employee sales transaction

CREATE TABLE fact_employee_sales (
    transaction_id INT PRIMARY KEY,
    employee_key INT,
    sales_amount DECIMAL(10,2),
    units_sold INT,

    FOREIGN KEY (employee_key)
        REFERENCES dim_employee(employee_key)
);

-- Adding sample sales made by the employees

INSERT INTO fact_employee_sales VALUES
(1, 1, 25000, 5),
(2, 2, 18000, 3),
(3, 1, 30000, 6),
(4, 3, 15000, 2);

-- Joining employee details with their sales

SELECT
    e.employee_name,
    e.department,
    SUM(f.sales_amount) AS total_sales,
    SUM(f.units_sold) AS total_units
FROM fact_employee_sales f
JOIN dim_employee e
    ON f.employee_key = e.employee_key
GROUP BY e.employee_name, e.department;

-- Comparing total sales across departments

SELECT
    e.department,
    SUM(f.sales_amount) AS department_sales
FROM fact_employee_sales f
JOIN dim_employee e
    ON f.employee_key = e.employee_key
GROUP BY e.department
ORDER BY department_sales DESC;

-- 5. SCD Type 1

-- Type 1 updates the existing row, so the old value is not kept.

CREATE TABLE customer_type1 (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50)
);

-- Adding the customers before making a change

INSERT INTO customer_type1 VALUES
(101, 'Rahul Sharma', 'Pune'),
(102, 'Priya Patel', 'Mumbai');

-- Checking the customer details first

SELECT * FROM customer_type1;

-- Rahul has moved to Mumbai, so updating his city here.

UPDATE customer_type1
SET city = 'Mumbai'
WHERE customer_id = 101;

-- Checking that the city was updated

SELECT * FROM customer_type1;

-- 6. SCD Type 2

-- Type 2 keeps the old row and adds a new row when customer details change.

CREATE TABLE customer_type2 (
    customer_key INT PRIMARY KEY,
    customer_id INT,
    customer_name VARCHAR(100),
    city VARCHAR(50),
    start_date DATE,
    end_date DATE,
    is_current BOOLEAN
);

-- Adding Rahul's first record with his original city

INSERT INTO customer_type2 VALUES
(1, 101, 'Rahul Sharma', 'Pune',
 '2026-01-01', NULL, TRUE);

-- Checking Rahul's current record before the change

SELECT * FROM customer_type2;

-- Rahul has moved to Mumbai, so closing his old record first.

UPDATE customer_type2
SET
    end_date = '2026-12-23',
    is_current = FALSE
WHERE customer_id = 101
AND is_current = TRUE;

-- Adding a new row with Rahul's updated city

INSERT INTO customer_type2 VALUES
(2, 101, 'Rahul Sharma', 'Mumbai',
 '2026-12-24', NULL, TRUE);

-- Viewing both versions of Rahul's record

SELECT *
FROM customer_type2
WHERE customer_id = 101
ORDER BY start_date;

-- Showing only the latest customer record

SELECT *
FROM customer_type2
WHERE is_current = TRUE;

-- Checking the full history of Rahul's details

SELECT
    customer_id,
    customer_name,
    city,
    start_date,
    end_date
FROM customer_type2
WHERE customer_id = 101
ORDER BY start_date;



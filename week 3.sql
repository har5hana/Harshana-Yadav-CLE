
-- Week 3 - SQL Fundamentals


-- 1. Creating a database

CREATE DATABASE company_db;

-- Select company_db before running the queries below.


-- 2. Creating tables

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50) NOT NULL
);


CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    age INT,
    salary DECIMAL(10,2),
    department_id INT,
    city VARCHAR(50),
    FOREIGN KEY (department_id)
    REFERENCES departments(department_id)
);


-- 3. Adding some sample records

INSERT INTO departments VALUES
(1, 'IT'),
(2, 'HR'),
(3, 'Finance'),
(4, 'Marketing');


INSERT INTO employees VALUES
(101, 'Rahul', 25, 45000, 1, 'Pune'),
(102, 'Priya', 28, 60000, 2, 'Mumbai'),
(103, 'Amit', 30, 75000, 1, 'Pune'),
(104, 'Sneha', 26, 50000, 3, 'Delhi'),
(105, 'Rohan', 32, 80000, 4, 'Mumbai'),
(106, 'Neha', 24, 40000, 1, 'Pune'),
(107, 'Karan', 29, 55000, 2, 'Delhi');


-- 4. Basic SELECT queries

-- Getting all employee details
SELECT * FROM employees;


-- Selecting only the columns we need
SELECT employee_name, salary
FROM employees;


-- Finding different cities
SELECT DISTINCT city
FROM employees;


-- Showing only the first 3 records
SELECT *
FROM employees
LIMIT 3;


-- Giving columns a different name in the output
SELECT employee_name AS name,
       salary AS monthly_salary
FROM employees;


-- 5. Filtering records

-- Employees earning more than 50000
SELECT *
FROM employees
WHERE salary > 50000;


-- Using AND to check two conditions
SELECT *
FROM employees
WHERE salary > 40000
AND city = 'Pune';


-- Using OR to check either condition
SELECT *
FROM employees
WHERE city = 'Pune'
OR city = 'Mumbai';


-- Excluding employees from Delhi
SELECT *
FROM employees
WHERE NOT city = 'Delhi';


-- Finding salaries within a range
SELECT *
FROM employees
WHERE salary BETWEEN 40000 AND 60000;


-- Checking multiple city names
SELECT *
FROM employees
WHERE city IN ('Pune', 'Mumbai');


-- Finding names starting with R
SELECT *
FROM employees
WHERE employee_name LIKE 'R%';


-- Finding names ending with a
SELECT *
FROM employees
WHERE employee_name LIKE '%a';


-- Checking for missing department IDs
SELECT *
FROM employees
WHERE department_id IS NULL;


-- 6. Sorting the results

-- Lowest salary first
SELECT *
FROM employees
ORDER BY salary ASC;


-- Highest salary first
SELECT *
FROM employees
ORDER BY salary DESC;


-- Sorting by city and then by salary
SELECT *
FROM employees
ORDER BY city ASC, salary DESC;


-- 7. Aggregate functions

-- Counting employees
SELECT COUNT(*)
FROM employees;


-- Calculating total salary
SELECT SUM(salary)
FROM employees;


-- Finding average salary
SELECT AVG(salary)
FROM employees;


-- Finding the highest salary
SELECT MAX(salary)
FROM employees;


-- Finding the lowest salary
SELECT MIN(salary)
FROM employees;


-- 8. GROUP BY

-- Number of employees in each city
SELECT city, COUNT(*) AS total_employees
FROM employees
GROUP BY city;


-- Average salary in each city
SELECT city, AVG(salary) AS average_salary
FROM employees
GROUP BY city;


-- Average salary in each department
SELECT department_id, AVG(salary) AS average_salary
FROM employees
GROUP BY department_id;


-- 9. HAVING

-- Departments having more than one employee
SELECT department_id, COUNT(*) AS total_employees
FROM employees
GROUP BY department_id
HAVING COUNT(*) > 1;


-- Departments where average salary is above 50000
SELECT department_id, AVG(salary) AS average_salary
FROM employees
GROUP BY department_id
HAVING AVG(salary) > 50000;


-- 10. Joining tables

-- INNER JOIN: matching records from both tables
SELECT e.employee_name,
       d.department_name
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id;


-- LEFT JOIN: all employees and their department details
SELECT e.employee_name,
       d.department_name
FROM employees e
LEFT JOIN departments d
ON e.department_id = d.department_id;


-- RIGHT JOIN: all departments and matching employees
SELECT e.employee_name,
       d.department_name
FROM employees e
RIGHT JOIN departments d
ON e.department_id = d.department_id;


-- FULL OUTER JOIN: all records from both tables
SELECT e.employee_name,
       d.department_name
FROM employees e
FULL OUTER JOIN departments d
ON e.department_id = d.department_id;


-- CROSS JOIN: combining every employee with every department
SELECT e.employee_name,
       d.department_name
FROM employees e
CROSS JOIN departments d;


-- SELF JOIN: comparing employees in the same department
SELECT
    e1.employee_name AS employee1,
    e2.employee_name AS employee2
FROM employees e1
JOIN employees e2
ON e1.department_id = e2.department_id
AND e1.employee_id < e2.employee_id;


-- 11. Subqueries

-- Employees earning more than the average salary
SELECT *
FROM employees
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
);


-- Finding the employee with the highest salary
SELECT *
FROM employees
WHERE salary = (
    SELECT MAX(salary)
    FROM employees
);


-- Getting employees who work in the IT department
SELECT *
FROM employees
WHERE department_id IN (
    SELECT department_id
    FROM departments
    WHERE department_name = 'IT'
);


-- 12. Adding constraints

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    age INT CHECK (age >= 18),
    city VARCHAR(50) DEFAULT 'Pune'
);


-- 13. Some useful SQL operations

-- CASE: assigning categories based on salary
SELECT employee_name,
       salary,
       CASE
           WHEN salary >= 70000 THEN 'High'
           WHEN salary >= 50000 THEN 'Medium'
           ELSE 'Low'
       END AS salary_category
FROM employees;


-- COALESCE: replacing NULL with a default value
SELECT employee_name,
       COALESCE(city, 'Unknown') AS employee_city
FROM employees;


-- NULLIF: returning NULL when both values are equal
SELECT NULLIF(10, 10);


-- Counting how many different cities are present
SELECT COUNT(DISTINCT city)
FROM employees;


-- 14. CTE (Common Table Expression)

-- Getting employees earning more than 50000
WITH high_salary AS (
    SELECT *
    FROM employees
    WHERE salary > 50000
)

SELECT *
FROM high_salary;


-- 15. Window functions

-- ROW_NUMBER: giving each employee a row number
SELECT employee_name,
       salary,
       ROW_NUMBER() OVER (
           ORDER BY salary DESC
       ) AS row_num
FROM employees;


-- RANK: ranking employees based on salary
SELECT employee_name,
       salary,
       RANK() OVER (
           ORDER BY salary DESC
       ) AS salary_rank
FROM employees;


-- DENSE_RANK: ranking without skipping rank numbers
SELECT employee_name,
       salary,
       DENSE_RANK() OVER (
           ORDER BY salary DESC
       ) AS dense_salary_rank
FROM employees;


-- Ranking employees within each department
SELECT employee_name,
       department_id,
       salary,
       RANK() OVER (
           PARTITION BY department_id
           ORDER BY salary DESC
       ) AS department_rank
FROM employees;


-- End of Week 3

SELECT 'Week 3 practice completed!' AS message;

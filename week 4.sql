
-- Week 4 - Advanced SQL and Data Engineering


-- 1. Using CASE statements

-- Getting department names from department IDs
SELECT employee_name,
       department_id,
       CASE department_id
           WHEN 1 THEN 'IT'
           WHEN 2 THEN 'HR'
           WHEN 3 THEN 'Finance'
           WHEN 4 THEN 'Marketing'
           ELSE 'Unknown'
       END AS department_name
FROM employees;


-- Grouping employees based on their salary
SELECT employee_name,
       salary,
       CASE
           WHEN salary >= 70000 THEN 'High Salary'
           WHEN salary >= 50000 THEN 'Medium Salary'
           WHEN salary >= 40000 THEN 'Low Salary'
           ELSE 'Very Low Salary'
       END AS salary_category
FROM employees;


-- Counting employees in different salary groups
SELECT
    COUNT(*) AS total_employees,
    SUM(CASE WHEN salary >= 60000 THEN 1 ELSE 0 END)
        AS high_salary_employees,
    SUM(CASE WHEN salary < 60000 THEN 1 ELSE 0 END)
        AS other_employees
FROM employees;


-- 2. Adding, updating and deleting records

-- Adding a new employee
INSERT INTO employees
VALUES (108, 'Arjun', 27, 65000, 1, 'Pune');


-- Changing the salary of an employee
UPDATE employees
SET salary = 70000
WHERE employee_id = 108;


-- Updating more than one column
UPDATE employees
SET salary = 75000,
    city = 'Mumbai'
WHERE employee_id = 108;


-- Removing a particular employee
DELETE FROM employees
WHERE employee_id = 108;


-- This removes all employee records, so don't run it
-- unless you actually want to clear the table.

-- DELETE FROM employees;


-- 3. Cleaning data

-- Finding records with missing information
SELECT *
FROM employees
WHERE employee_name IS NULL
OR salary IS NULL;


-- Replacing empty city values with Unknown
SELECT employee_name,
       COALESCE(city, 'Unknown') AS city
FROM employees;


-- Checking if any employee names are repeated
SELECT employee_name,
       COUNT(*) AS total
FROM employees
GROUP BY employee_name
HAVING COUNT(*) > 1;


-- Removing extra spaces from names
SELECT TRIM(employee_name)
FROM employees;


-- Changing names to uppercase
SELECT UPPER(employee_name)
FROM employees;


-- Changing names to lowercase
SELECT LOWER(employee_name)
FROM employees;


-- Finding the number of characters in each name
SELECT employee_name,
       LENGTH(employee_name)
FROM employees;


-- 4. Changing and calculating data

-- Calculating yearly salary from monthly salary
SELECT employee_name,
       salary,
       salary * 12 AS annual_salary
FROM employees;


-- Calculating a 10% bonus
SELECT employee_name,
       salary,
       salary * 0.10 AS bonus,
       salary + (salary * 0.10) AS total_salary
FROM employees;


-- Joining text and department information
SELECT
    employee_name || ' works in department ' ||
    department_id AS employee_details
FROM employees;


-- Getting today's date and current time
SELECT CURRENT_DATE;

SELECT CURRENT_TIMESTAMP;


-- Getting year, month and day separately
SELECT
    EXTRACT(YEAR FROM CURRENT_DATE) AS current_year,
    EXTRACT(MONTH FROM CURRENT_DATE) AS current_month,
    EXTRACT(DAY FROM CURRENT_DATE) AS current_day;


-- 5. Improving query performance

-- Creating an index on employee name
CREATE INDEX idx_employee_name
ON employees(employee_name);


-- Creating an index on salary
CREATE INDEX idx_employee_salary
ON employees(salary);


-- Creating an index using two columns
CREATE INDEX idx_department_salary
ON employees(department_id, salary);


-- Checking how a query will be executed
EXPLAIN
SELECT *
FROM employees
WHERE employee_id = 101;


-- Checking actual query execution details
EXPLAIN ANALYZE
SELECT *
FROM employees
WHERE salary > 50000;


-- Removing an index
DROP INDEX IF EXISTS idx_employee_name;


-- 6. Working with views

-- Creating a view with employee and department details
CREATE VIEW employee_details AS
SELECT
    e.employee_id,
    e.employee_name,
    e.salary,
    d.department_name
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id;


-- Viewing the saved result
SELECT * FROM employee_details;


-- Getting employees earning more than 50000
SELECT *
FROM employee_details
WHERE salary > 50000;


-- Creating a view for employees with higher salaries
CREATE OR REPLACE VIEW high_salary_employees AS
SELECT *
FROM employees
WHERE salary > 60000;


SELECT * FROM high_salary_employees;


-- Removing the view
DROP VIEW IF EXISTS high_salary_employees;


-- 7. Stored procedures

-- Creating a procedure to increase employee salary
CREATE OR REPLACE PROCEDURE
increase_salary(
    emp_id INT,
    increment_amount DECIMAL
)
LANGUAGE plpgsql
AS $$
BEGIN
    UPDATE employees
    SET salary = salary + increment_amount
    WHERE employee_id = emp_id;
END;
$$;


-- Giving employee 101 a salary increase of 5000
CALL increase_salary(101, 5000);


-- Checking the updated details
SELECT *
FROM employees
WHERE employee_id = 101;


-- 8. Transactions

-- Starting a transaction and updating salary
BEGIN;

UPDATE employees
SET salary = salary + 1000
WHERE employee_id = 102;

-- Saving the changes
COMMIT;


-- Trying an update and cancelling it
BEGIN;

UPDATE employees
SET salary = salary + 10000
WHERE employee_id = 103;

-- Undoing the update
ROLLBACK;


-- Using savepoint to go back to an earlier stage
BEGIN;

UPDATE employees
SET salary = salary + 1000
WHERE employee_id = 101;

SAVEPOINT first_update;

UPDATE employees
SET salary = salary + 2000
WHERE employee_id = 102;

-- Undoing only the second update
ROLLBACK TO SAVEPOINT first_update;

COMMIT;


-- 9. Using CTEs

-- Finding departments with average salary above 50000
WITH department_salary AS (
    SELECT
        department_id,
        AVG(salary) AS average_salary
    FROM employees
    GROUP BY department_id
)

SELECT *
FROM department_salary
WHERE average_salary > 50000;


-- Using two CTEs in the same query
WITH employee_count AS (
    SELECT department_id,
           COUNT(*) AS total_employees
    FROM employees
    GROUP BY department_id
),

average_salary AS (
    SELECT department_id,
           AVG(salary) AS avg_salary
    FROM employees
    GROUP BY department_id
)

SELECT
    e.department_id,
    e.total_employees,
    a.avg_salary
FROM employee_count e
JOIN average_salary a
ON e.department_id = a.department_id;


-- 10. More practice with window functions

-- Finding the second highest salary
SELECT *
FROM (
    SELECT
        employee_name,
        salary,
        DENSE_RANK() OVER (
            ORDER BY salary DESC
        ) AS salary_rank
    FROM employees
) ranked_employees
WHERE salary_rank = 2;


-- Finding the highest paid employee in each department
SELECT *
FROM (
    SELECT
        employee_name,
        department_id,
        salary,
        ROW_NUMBER() OVER (
            PARTITION BY department_id
            ORDER BY salary DESC
        ) AS row_num
    FROM employees
) ranked
WHERE row_num = 1;


-- Calculating a running total of salaries
SELECT
    employee_name,
    salary,
    SUM(salary) OVER (
        ORDER BY employee_id
    ) AS running_total
FROM employees;


-- 11. Practising a simple ETL process using SQL

-- Creating a table to store original employee data
CREATE TABLE raw_employees (
    employee_id INT,
    employee_name VARCHAR(100),
    salary DECIMAL(10,2),
    department_id INT,
    city VARCHAR(50),
    load_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


-- Adding some raw records
INSERT INTO raw_employees
(employee_id, employee_name, salary, department_id, city)
VALUES
(201, '  Rahul  ', 45000, 1, 'Pune'),
(202, 'Priya', 60000, 2, 'Mumbai'),
(203, 'Amit', 75000, 1, 'Pune'),
(204, 'Sneha', 50000, 3, 'Delhi');


-- Cleaning the names and city values
SELECT
    employee_id,
    UPPER(TRIM(employee_name)) AS employee_name,
    salary,
    department_id,
    UPPER(TRIM(city)) AS city
FROM raw_employees;


-- Creating another table for cleaned records
CREATE TABLE processed_employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100),
    salary DECIMAL(10,2),
    department_id INT,
    city VARCHAR(50)
);


-- Moving cleaned data into the new table
INSERT INTO processed_employees
(
    employee_id,
    employee_name,
    salary,
    department_id,
    city
)
SELECT
    employee_id,
    UPPER(TRIM(employee_name)),
    salary,
    department_id,
    UPPER(TRIM(city))
FROM raw_employees;


-- Checking the processed records
SELECT * FROM processed_employees;


-- 12. Incremental data loading

-- Adding only records that are not already present
INSERT INTO processed_employees
(
    employee_id,
    employee_name,
    salary,
    department_id,
    city
)
SELECT
    employee_id,
    UPPER(TRIM(employee_name)),
    salary,
    department_id,
    UPPER(TRIM(city))
FROM raw_employees
ON CONFLICT (employee_id)
DO NOTHING;


-- 13. UPSERT

-- Adding a new employee or updating existing details
INSERT INTO processed_employees
(
    employee_id,
    employee_name,
    salary,
    department_id,
    city
)
VALUES
(201, 'RAHUL', 50000, 1, 'PUNE')

ON CONFLICT (employee_id)
DO UPDATE SET
    salary = EXCLUDED.salary,
    city = EXCLUDED.city;


-- 14. Finding and removing duplicate records

-- Checking for repeated employee IDs
SELECT
    employee_id,
    COUNT(*) AS total
FROM raw_employees
GROUP BY employee_id
HAVING COUNT(*) > 1;


-- Keeping the latest record and removing older duplicates
WITH duplicates AS (
    SELECT
        ctid,
        ROW_NUMBER() OVER (
            PARTITION BY employee_id
            ORDER BY load_date DESC
        ) AS row_num
    FROM raw_employees
)

DELETE FROM raw_employees
WHERE ctid IN (
    SELECT ctid
    FROM duplicates
    WHERE row_num > 1
);


-- 15. Checking whether the data is correct

-- Counting processed records
SELECT COUNT(*)
FROM processed_employees;


-- Finding salaries that should not be negative
SELECT *
FROM processed_employees
WHERE salary < 0;


-- Checking for missing employee names
SELECT *
FROM processed_employees
WHERE employee_name IS NULL;


-- Checking for duplicate employee IDs
SELECT employee_id,
       COUNT(*) AS total
FROM processed_employees
GROUP BY employee_id
HAVING COUNT(*) > 1;


-- Week 4 practice completed!

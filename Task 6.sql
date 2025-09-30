-- ==================================================
-- STEP 1: CREATE DATABASE
-- ==================================================
DROP DATABASE SubqueryDemo;

CREATE DATABASE SubqueryDemo;
USE SubqueryDemo;

-- ==================================================
-- STEP 2: CREATE TABLES
-- ==================================================

-- Employees Table
CREATE TABLE Employees (
    emp_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    department VARCHAR(50),
    salary DECIMAL(10,2)
);

-- Departments Table
CREATE TABLE Departments (
    dept_id INT AUTO_INCREMENT PRIMARY KEY,
    dept_name VARCHAR(50),
    location VARCHAR(50)
);

-- Insert Sample Data
INSERT INTO Employees (name, department, salary) VALUES
('Raj', 'HR', 40000),
('Simran', 'IT', 60000),
('Amit', 'Finance', 55000),
('Priya', 'IT', 75000),
('Karan', 'HR', 42000);

INSERT INTO Departments (dept_name, location) VALUES
('HR', 'Delhi'),
('IT', 'Bangalore'),
('Finance', 'Mumbai');

-- ==================================================
-- INTERVIEW QUESTIONS WITH QUERY EXAMPLES
-- ==================================================

-- Q1. What is a subquery?
-- Example: Employees with salary above average salary
SELECT name, salary
FROM Employees
WHERE salary > (SELECT AVG(salary) FROM Employees);

-- Q2. Difference between subquery and join?
-- Subquery Example: IT employees only
SELECT name
FROM Employees
WHERE department = (SELECT dept_name FROM Departments WHERE dept_id=2);

-- Join Example (same purpose, using JOIN instead of subquery):
SELECT e.name, d.location
FROM Employees 
JOIN Departments d ON e.department = d.dept_name
WHERE d.dept_id=2;

-- Q3. What is a correlated subquery?
-- Example: Employees whose salary > average salary of their department
SELECT name, salary, department
FROM Employees e
WHERE salary > (
    SELECT AVG(salary) 
    FROM Employees e2 
    WHERE e2.department = e.department
);

-- Q4. Can subqueries return multiple rows?
-- Example: Yes, using IN (employees whose dept exists in Departments table)
SELECT name, department
FROM Employees
WHERE department IN (SELECT dept_name FROM Departments);

-- Q5. How does EXISTS work?
-- Example: List employees only if their department exists in Departments
SELECT name, department
FROM Employees e
WHERE EXISTS (
    SELECT 1 
    FROM Departments d 
    WHERE d.dept_name = e.department
);

-- Q6. How is performance affected by subqueries?
-- NOTE: No direct code answer. 
-- Correlated subqueries run once per row (slower). Joins often faster.
-- But here is an example correlated subquery (already shown in Q3).

-- Q7. What is a scalar subquery?
-- Example: Display each employee with highest salary (single value subquery)
SELECT name, salary,
       (SELECT MAX(salary) FROM Employees) AS highest_salary
FROM Employees;

-- Q8. Where can we use subqueries?
-- Example: Subquery in HAVING clause (departments with avg salary > MIN salary of all employees)
SELECT department, AVG(salary) AS avg_salary
FROM Employees
GROUP BY department
HAVING AVG(salary) > (SELECT MIN(salary) FROM Employees);

-- Q9. Can a subquery be in FROM clause?
-- Example: Yes. Derived table for department averages
SELECT dept, avg_sal
FROM (
    SELECT department AS dept, AVG(salary) AS avg_sal
    FROM Employees
    GROUP BY department
) AS dept_avg
WHERE avg_sal > 50000;

-- Q10. What is a derived table?
-- Already shown in Q9.
-- Derived table is a subquery in FROM clause that acts like a temporary table.


-- ==========================================
-- SQL PRACTICE: BASIC SELECT AND WHERE
-- Dataset: Employees
-- ==========================================

-- Q1. Display all employee records.
SELECT *
FROM employees;


-- Q2. Display employee names and salaries.
SELECT Name, Salary
FROM employees;


-- Q3. Find employees earning more than 45000.
SELECT *
FROM employees
WHERE Salary > 45000;


-- Q4. Find employees working in the IT department.
SELECT *
FROM employees
WHERE Department = 'IT';


-- Q5. Find employees living in Delhi.
SELECT *
FROM employees
WHERE City = 'Delhi';


-- Q6. Find employees earning less than 40000.
SELECT *
FROM employees
WHERE Salary < 40000;


-- Q7. Find employees earning exactly 50000.
SELECT *
FROM employees
WHERE Salary = 50000;

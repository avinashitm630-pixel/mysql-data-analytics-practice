
-- ==========================================
-- SQL PRACTICE: FILTERING OPERATORS
-- Dataset: Employees
-- Topics: AND, OR, IN, NOT IN, DISTINCT
-- ==========================================

-- Q1. Employees working in IT and earning
-- more than 55000.
SELECT *
FROM employees
WHERE Department = 'IT'
AND Salary > 55000;


-- Q2. Employees living in Delhi or Noida.
SELECT *
FROM employees
WHERE City = 'Delhi'
OR City = 'Noida';


-- Q3. Employees belonging to IT or Finance.
SELECT *
FROM employees
WHERE Department IN ('IT', 'Finance');


-- Q4. Employees not belonging to HR or Sales.
SELECT *
FROM employees
WHERE Department NOT IN ('HR', 'Sales');


-- Q5. Display all unique cities.
SELECT DISTINCT City
FROM employees;


-- Q6. Display all unique departments.
SELECT DISTINCT Department
FROM employees;


-- Q7. Employees working in IT OR earning
-- more than 60000.
SELECT *
FROM employees
WHERE Department = 'IT'
OR Salary > 60000;


-- Q8. Employees in IT or Finance who earn
-- more than 55000.
SELECT *
FROM employees
WHERE (Department = 'IT' OR Department = 'Finance')
AND Salary > 55000;

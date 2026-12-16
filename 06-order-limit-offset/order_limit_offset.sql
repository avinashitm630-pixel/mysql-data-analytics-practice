
-- ==========================================
-- SQL PRACTICE: ORDER BY, LIMIT AND OFFSET
-- Dataset: Employees
-- ==========================================

-- Q1. Display employees in ascending
-- order of salary.
SELECT *
FROM employees
ORDER BY Salary ASC;


-- Q2. Display employees in descending
-- order of salary.
SELECT *
FROM employees
ORDER BY Salary DESC;


-- Q3. Display employees alphabetically
-- by name.
SELECT *
FROM employees
ORDER BY Name ASC;


-- Q4. Display employees by department
-- and then salary in descending order.
SELECT *
FROM employees
ORDER BY Department ASC, Salary DESC;


-- Q5. Find the top 3 highest-paid employees.
SELECT Name, Salary
FROM employees
ORDER BY Salary DESC
LIMIT 3;


-- Q6. Find the 2 lowest-paid employees.
SELECT Name, Salary
FROM employees
ORDER BY Salary ASC
LIMIT 2;


-- Q7. Find the second-highest salary.
SELECT DISTINCT Salary
FROM employees
ORDER BY Salary DESC
LIMIT 1 OFFSET 1;


-- Q8. Display the next 3 employees
-- after skipping the first 2 records.
SELECT *
FROM employees
ORDER BY EmpID ASC
LIMIT 3 OFFSET 2;


-- Q9. Find the top 2 highest-paid
-- employees in IT.
SELECT Name, Salary
FROM employees
WHERE Department = 'IT'
ORDER BY Salary DESC
LIMIT 2;

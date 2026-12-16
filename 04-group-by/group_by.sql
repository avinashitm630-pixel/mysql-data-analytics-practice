
-- ==========================================
-- SQL PRACTICE: GROUP BY
-- Dataset: Employees
-- ==========================================

-- Q1. Count employees in each department.
SELECT Department, COUNT(*)
FROM employees
GROUP BY Department;


-- Q2. Calculate average salary by department.
SELECT Department, AVG(Salary)
FROM employees
GROUP BY Department;


-- Q3. Find maximum salary in each city.
SELECT City, MAX(Salary)
FROM employees
GROUP BY City;


-- Q4. Calculate total salary by department.
SELECT Department, SUM(Salary)
FROM employees
GROUP BY Department;


-- Q5. Count employees in each city.
SELECT City, COUNT(*)
FROM employees
GROUP BY City;


-- Q6. Find minimum salary in each department.
SELECT Department, MIN(Salary)
FROM employees
GROUP BY Department;


-- Q7. Calculate average salary by city.
SELECT City, AVG(Salary)
FROM employees
GROUP BY City;

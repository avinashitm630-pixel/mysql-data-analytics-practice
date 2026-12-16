
-- ==========================================
-- SQL PRACTICE: HAVING
-- Dataset: Employees
-- ==========================================

-- Q1. Find departments having more than
-- 2 employees.
SELECT Department, COUNT(*)
FROM employees
GROUP BY Department
HAVING COUNT(*) > 2;


-- Q2. Find departments having average
-- salary greater than 40000.
SELECT Department, AVG(Salary)
FROM employees
GROUP BY Department
HAVING AVG(Salary) > 40000;


-- Q3. Find cities having more than
-- 2 employees.
SELECT City, COUNT(*)
FROM employees
GROUP BY City
HAVING COUNT(*) > 2;


-- Q4. Find departments where total
-- salary is greater than 100000.
SELECT Department, SUM(Salary)
FROM employees
GROUP BY Department
HAVING SUM(Salary) > 100000;


-- Q5. Find cities where maximum
-- salary is greater than 50000.
SELECT City, MAX(Salary)
FROM employees
GROUP BY City
HAVING MAX(Salary) > 50000;


-- Q6. Find departments where minimum
-- salary is greater than 30000.
SELECT Department, MIN(Salary)
FROM employees
GROUP BY Department
HAVING MIN(Salary) > 30000;


-- ==========================================
-- COMBINED SQL PRACTICE
-- Dataset: Employees
-- Topics: WHERE, GROUP BY, HAVING, ORDER BY
-- ==========================================

-- Q1. Find total salary by department,
-- considering employees earning above 35000.
SELECT Department, SUM(Salary)
FROM employees
WHERE Salary > 35000
GROUP BY Department;


-- Q2. Find departments having more than
-- 2 employees.
SELECT Department, COUNT(*)
FROM employees
GROUP BY Department
HAVING COUNT(*) > 2;


-- Q3. Find average salary by city,
-- considering salaries above 40000.
SELECT City, AVG(Salary)
FROM employees
WHERE Salary > 40000
GROUP BY City;


-- Q4. Find departments whose total salary
-- is greater than 100000.
SELECT Department, SUM(Salary)
FROM employees
GROUP BY Department
HAVING SUM(Salary) > 100000;


-- Q5. Find department-wise total salary
-- and sort from highest to lowest.
SELECT Department, SUM(Salary) AS total_salary
FROM employees
GROUP BY Department
ORDER BY total_salary DESC;


-- Q6. Find departments with at least
-- 2 employees and average salary above 40000.
SELECT Department, COUNT(*) AS employee_count,
       AVG(Salary) AS avg_salary
FROM employees
GROUP BY Department
HAVING COUNT(*) >= 2
AND AVG(Salary) > 40000;


-- Q7. Find total salary by department,
-- only for employees in Delhi or Noida.
SELECT Department, SUM(Salary) AS total_salary
FROM employees
WHERE City IN ('Delhi', 'Noida')
GROUP BY Department;


-- Q8. Find the top 2 departments by
-- total salary.
SELECT Department, SUM(Salary) AS total_salary
FROM employees
GROUP BY Department
ORDER BY total_salary DESC
LIMIT 2;

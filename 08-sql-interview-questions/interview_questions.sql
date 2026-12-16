
-- =====================================================
-- SQL INTERVIEW QUESTIONS AND SOLUTIONS
-- Project: Employee Data Analysis
-- Database: MySQL
-- Table: employees
-- Topics: SELECT, WHERE, GROUP BY, HAVING,
--         Aggregate Functions, ORDER BY, LIMIT, OFFSET
-- =====================================================


-- Q1. How many employees are there in the company?
SELECT COUNT(*) AS total_employees
FROM employees;

-- Expected Output:
-- total_employees
-- 10


-- Q2. Find the highest and lowest employee salaries.
SELECT
    MAX(Salary) AS highest_salary,
    MIN(Salary) AS lowest_salary
FROM employees;

-- Expected Output:
-- highest_salary | lowest_salary
-- 70000          | 30000


-- Q3. Find the number of employees in each department.
SELECT
    Department,
    COUNT(*) AS employee_count
FROM employees
GROUP BY Department
ORDER BY employee_count DESC;

-- Expected Output:
-- Department | employee_count
-- IT         | 3
-- Sales      | 3
-- HR         | 2
-- Finance    | 2


-- Q4. Calculate the average salary of each department.
SELECT
    Department,
    AVG(Salary) AS average_salary
FROM employees
GROUP BY Department
ORDER BY average_salary DESC;

-- Expected Output:
-- Department | average_salary
-- IT         | 60000
-- Finance    | 60000
-- HR         | 40000
-- Sales      | 39333.33


-- Q5. Calculate total salary expenditure
-- for each department.
SELECT
    Department,
    SUM(Salary) AS total_salary
FROM employees
GROUP BY Department
ORDER BY total_salary DESC;

-- Expected Output:
-- Department | total_salary
-- IT         | 180000
-- Finance    | 120000
-- Sales      | 118000
-- HR         | 80000


-- Q6. Find departments having more than
-- 2 employees.
SELECT
    Department,
    COUNT(*) AS employee_count
FROM employees
GROUP BY Department
HAVING COUNT(*) > 2;

-- Expected Output:
-- Department | employee_count
-- IT         | 3
-- Sales      | 3


-- Q7. Find departments whose average salary
-- is greater than 45000.
SELECT
    Department,
    AVG(Salary) AS average_salary
FROM employees
GROUP BY Department
HAVING AVG(Salary) > 45000;

-- Expected Output:
-- Department | average_salary
-- IT         | 60000
-- Finance    | 60000


-- Q8. Find cities where total salary
-- expenditure exceeds 100000.
SELECT
    City,
    SUM(Salary) AS total_salary
FROM employees
GROUP BY City
HAVING SUM(Salary) > 100000
ORDER BY total_salary DESC;

-- Expected Output:
-- City  | total_salary
-- Delhi | 233000
-- Noida | 170000


-- Q9. Find employees from IT or Finance
-- earning more than 55000.
SELECT
    Name,
    Department,
    Salary
FROM employees
WHERE Department IN ('IT', 'Finance')
AND Salary > 55000
ORDER BY Salary DESC;

-- Expected Output:
-- Name   | Department | Salary
-- Simran | IT         | 70000
-- Arjun  | Finance    | 65000
-- Priya  | IT         | 60000


-- Q10. Find the second-highest distinct salary.
SELECT DISTINCT Salary
FROM employees
ORDER BY Salary DESC
LIMIT 1 OFFSET 1;

-- Expected Output:
-- Salary
-- 65000


-- Q11. Find the top 3 highest-paid employees.
SELECT
    Name,
    Department,
    Salary
FROM employees
ORDER BY Salary DESC
LIMIT 3;

-- Expected Output:
-- Name   | Department | Salary
-- Simran | IT         | 70000
-- Arjun  | Finance    | 65000
-- Priya  | IT         | 60000


-- Q12. Find departments where minimum salary
-- is above 30000 and maximum salary
-- is below 70000.
SELECT
    Department,
    MIN(Salary) AS minimum_salary,
    MAX(Salary) AS maximum_salary
FROM employees
GROUP BY Department
HAVING MIN(Salary) > 30000
AND MAX(Salary) < 70000;

-- Expected Output:
-- Department | minimum_salary | maximum_salary
-- HR         | 35000          | 45000
-- Finance    | 55000          | 65000


-- Q13. Find cities having at least 2 employees
-- earning more than 40000.
SELECT
    City,
    COUNT(*) AS employee_count
FROM employees
WHERE Salary > 40000
GROUP BY City
HAVING COUNT(*) >= 2
ORDER BY employee_count DESC;

-- Expected Output:
-- City  | employee_count
-- Delhi | 4
-- Noida | 2


-- Q14. Calculate total salary by department
-- for employees working in Delhi or Noida.
SELECT
    Department,
    SUM(Salary) AS total_salary
FROM employees
WHERE City IN ('Delhi', 'Noida')
GROUP BY Department
ORDER BY total_salary DESC;

-- Expected Output:
-- Department | total_salary
-- IT         | 180000
-- Sales      | 78000
-- Finance    | 65000
-- HR         | 80000


-- Q15. ADVANCED INTERVIEW QUESTION
-- Find departments where:
-- 1. Employees earn more than 35000.
-- 2. At least 2 employees qualify.
-- 3. Average salary exceeds 45000.
-- 4. Total salary exceeds 100000.
-- Display department, employee count,
-- average salary and total salary.
-- Sort by total salary descending.

SELECT
    Department,
    COUNT(*) AS employee_count,
    AVG(Salary) AS average_salary,
    SUM(Salary) AS total_salary
FROM employees
WHERE Salary > 35000
GROUP BY Department
HAVING COUNT(*) >= 2
AND AVG(Salary) > 45000
AND SUM(Salary) > 100000
ORDER BY total_salary DESC;

-- Expected Output:
-- Department | employee_count | average_salary | total_salary
-- IT         | 3              | 60000          | 180000
-- Finance    | 2              | 60000          | 120000


-- =====================================================
-- END OF SQL INTERVIEW PRACTICE
-- =====================================================

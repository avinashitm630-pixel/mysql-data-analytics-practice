
-- PROJECT: Employee Salary & Department Analysis
-- DATABASE: MySQL
-- ROLE: Junior Data Analyst

-- Select your database before running this script.
-- USE your_database_name;


-- Q1. Total number of employees
SELECT COUNT(*) AS total_employees
FROM employees;


-- Q2. Total monthly salary expenditure
SELECT SUM(Salary) AS total_salary_expenditure
FROM employees;


-- Q3. Average employee salary
SELECT AVG(Salary) AS average_salary
FROM employees;


-- Q4. Department with highest total salary expenditure
SELECT
    Department,
    SUM(Salary) AS total_salary
FROM employees
GROUP BY Department
ORDER BY total_salary DESC
LIMIT 1;


-- Q5. Department with highest average salary
SELECT
    Department,
    AVG(Salary) AS average_salary
FROM employees
GROUP BY Department
ORDER BY average_salary DESC
LIMIT 1;


-- Q6. Employee count by department
SELECT
    Department,
    COUNT(*) AS employee_count
FROM employees
GROUP BY Department
ORDER BY employee_count DESC;


-- Q7. City-wise salary expenditure
SELECT
    City,
    SUM(Salary) AS total_salary
FROM employees
GROUP BY City
ORDER BY total_salary DESC;


-- Q8. Top three highest-paid employees
SELECT
    Name,
    Department,
    Salary
FROM employees
ORDER BY Salary DESC
LIMIT 3;


-- Q9. Employees earning more than 50000
SELECT COUNT(*) AS employees_above_50000
FROM employees
WHERE Salary > 50000;


-- Q10. Departments with average salary above 45000
SELECT
    Department,
    AVG(Salary) AS average_salary
FROM employees
GROUP BY Department
HAVING AVG(Salary) > 45000
ORDER BY average_salary DESC;

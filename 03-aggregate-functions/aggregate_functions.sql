
-- ==========================================
-- SQL PRACTICE: AGGREGATE FUNCTIONS
-- Dataset: Employees
-- Topics: COUNT, SUM, AVG, MIN, MAX
-- ==========================================

-- Q1. Find the highest salary.
SELECT MAX(Salary)
FROM employees;


-- Q2. Find the lowest salary.
SELECT MIN(Salary)
FROM employees;


-- Q3. Calculate the average salary.
SELECT AVG(Salary)
FROM employees;


-- Q4. Count total employees.
SELECT COUNT(*)
FROM employees;


-- Q5. Calculate the total salary.
SELECT SUM(Salary)
FROM employees;


-- Q6. Count employees in IT.
SELECT COUNT(*)
FROM employees
WHERE Department = 'IT';


-- Q7. Find the maximum salary in Delhi.
SELECT MAX(Salary)
FROM employees
WHERE City = 'Delhi';


-- Q8. Calculate the average salary of IT employees.
SELECT AVG(Salary)
FROM employees
WHERE Department = 'IT';


-- Q9. Find the total salary of Finance employees.
SELECT SUM(Salary)
FROM employees
WHERE Department = 'Finance';

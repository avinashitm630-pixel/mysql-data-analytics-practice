
-- ============================================
-- PROJECT: SQL JOINS PRACTICE
-- DATABASE: MySQL
-- TOPIC: INNER JOIN, LEFT JOIN, RIGHT JOIN
-- ============================================

-- Select your database
-- USE your_database_name;


-- ============================================
-- STEP 1: CREATE DEPARTMENTS TABLE
-- ============================================

CREATE TABLE IF NOT EXISTS departments (
    Department VARCHAR(50) PRIMARY KEY
);

INSERT IGNORE INTO departments (Department)
VALUES
('IT'),
('HR'),
('Sales'),
('Finance'),
('Marketing');


-- ============================================
-- STEP 2: INNER JOIN
-- Return only matching records
-- ============================================

SELECT
    e.EmpID,
    e.Name,
    e.Department,
    e.Salary
FROM employees e
INNER JOIN departments d
    ON e.Department = d.Department;


-- ============================================
-- STEP 3: LEFT JOIN
-- Return all employees, including unmatched employees
-- ============================================

SELECT
    e.EmpID,
    e.Name,
    e.Department,
    d.Department AS MatchedDepartment
FROM employees e
LEFT JOIN departments d
    ON e.Department = d.Department;


-- ============================================
-- STEP 4: RIGHT JOIN
-- Return all departments, including departments
-- that have no employees
-- ============================================

SELECT
    e.Name,
    d.Department
FROM employees e
RIGHT JOIN departments d
    ON e.Department = d.Department;


-- ============================================
-- STEP 5: JOIN WITH AGGREGATE FUNCTIONS
-- Find department-wise employee count and payroll
-- ============================================

SELECT
    d.Department,
    COUNT(e.EmpID) AS TotalEmployees,
    COALESCE(SUM(e.Salary), 0) AS TotalSalary
FROM departments d
LEFT JOIN employees e
    ON d.Department = e.Department
GROUP BY d.Department
ORDER BY TotalSalary DESC;


-- ============================================
-- STEP 6: JOIN WITH WHERE
-- Employees earning more than 45000
-- ============================================

SELECT
    e.Name,
    d.Department,
    e.Salary
FROM employees e
INNER JOIN departments d
    ON e.Department = d.Department
WHERE e.Salary > 45000
ORDER BY e.Salary DESC;

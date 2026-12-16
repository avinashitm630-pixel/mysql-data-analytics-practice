# mysql-data-analytics-practice-mine
all important concepts of SQL 
//# SQL Learning & Practice Portfolio

## About This Repository

Welcome to my SQL Learning and Practice Portfolio.

I am developing my SQL skills to prepare for opportunities in:

- Data Analyst
- Business Analyst
- BI Developer
- MIS Analyst

This repository documents my practical SQL learning journey, including queries, exercises, datasets and interview preparation.

## Technologies & Tools

- SQL
- Relational Database Concepts
- GitHub for version control and portfolio management

## Topics Covered

| No. | SQL Topic | Concepts Practised |
|---|---|---|
| 1 | Basic SQL | SELECT, FROM, WHERE |
| 2 | Filtering | AND, OR |
| 3 | Filtering Operators | IN, NOT IN |
| 4 | Unique Records | DISTINCT |
| 5 | Aggregate Functions | COUNT, SUM, AVG, MIN, MAX |
| 6 | Grouping Data | GROUP BY |
| 7 | Filtering Groups | HAVING |
| 8 | Combined Queries | WHERE + GROUP BY + HAVING |

## Practice Dataset

I am using a sample Employees dataset containing 10 records.

**Table Name:** Employees

**Columns:**
- EmpID
- Name
- Department
- Salary
- City

The dataset is used to practise SQL queries involving employee information, salary analysis, department-wise reporting and city-wise analysis.

## Practical SQL Examples

### 1. Filtering Employees

Find employees earning more than 40,000.

```sql
SELECT *
FROM employees
WHERE salary > 40000;
```

### 2. Aggregate Functions

Calculate the average salary of all employees.

```sql
SELECT AVG(salary)
FROM employees;
```

### 3. GROUP BY

Calculate the number of employees in each department.

```sql
SELECT department, COUNT(*)
FROM employees
GROUP BY department;
```

### 4. HAVING

Find departments having more than two employees.

```sql
SELECT department, COUNT(*)
FROM employees
GROUP BY department
HAVING COUNT(*) > 2;
```

### 5. Combined SQL Query

Find departments where employees earning more than 35,000 have a combined salary greater than 100,000.

```sql
SELECT department, COUNT(*), SUM(salary)
FROM employees
WHERE salary > 35000
GROUP BY department
HAVING SUM(salary) > 100000;
```

## Learning Approach

My learning approach focuses on:

- Writing SQL queries independently.
- Solving practical business-related problems.
- Understanding query logic and execution order.
- Practising progressively difficult interview questions.
- Correcting mistakes and improving query-writing skills.

## Upcoming Topics

- ORDER BY
- LIMIT and OFFSET
- SQL JOINS
- Subqueries
- CASE WHEN
- Window Functions
- Common Table Expressions (CTEs)

## Repository Updates

I will regularly update this repository as I complete new SQL topics, exercises and practical projects.

**Goal:** Develop strong SQL skills and build a practical portfolio for Data Analyst and BI-related job opportunities.

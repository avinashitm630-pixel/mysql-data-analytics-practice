
CREATE TABLE employees (
    EmpID INT PRIMARY KEY,
    Name VARCHAR(50),
    Department VARCHAR(50),
    Salary DECIMAL(10,2),
    City VARCHAR(50)
);

INSERT INTO employees
(EmpID, Name, Department, Salary, City)
VALUES
(1, 'Rahul', 'IT', 50000, 'Delhi'),
(2, 'Amit', 'HR', 35000, 'Noida'),
(3, 'Priya', 'IT', 60000, 'Delhi'),
(4, 'Neha', 'Sales', 40000, 'Gurgaon'),
(5, 'Karan', 'HR', 45000, 'Delhi'),
(6, 'Simran', 'IT', 70000, 'Noida'),
(7, 'Mohit', 'Sales', 30000, 'Delhi'),
(8, 'Pooja', 'Finance', 55000, 'Gurgaon'),
(9, 'Arjun', 'Finance', 65000, 'Noida'),
(10, 'Sneha', 'Sales', 48000, 'Delhi');

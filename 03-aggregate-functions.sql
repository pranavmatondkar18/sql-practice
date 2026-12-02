
-- SQL Practice: Aggregate Functions
-- Topics: COUNT, SUM, AVG, MAX, MIN

-- Q1. Count total employees
SELECT COUNT(*) FROM employees;

-- Q2. Calculate average salary
SELECT AVG(salary) FROM employees;

-- Q3. Find highest salary
SELECT MAX(salary) FROM employees;

-- Q4. Find lowest salary
SELECT MIN(salary) FROM employees;

-- Q5. Calculate total salary
SELECT SUM(salary) FROM employees;

-- Q6. Count IT employees
SELECT COUNT(*) FROM employees
WHERE department = 'IT';

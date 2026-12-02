
-- SQL Practice: Filtering Operators
-- Topics: IN, BETWEEN, LIKE

-- Q1. Find employees working in IT, HR, or Marketing
SELECT name FROM employees
WHERE department IN ('IT', 'HR', 'Marketing');

-- Q2. Find employees earning between 45000 and 75000
SELECT name FROM employees
WHERE salary BETWEEN 45000 AND 75000;

-- Q3. Find employees whose names start with 'S'
SELECT name FROM employees
WHERE name LIKE 'S%';

-- Q4. Find employees whose names end with 'a'
SELECT name FROM employees
WHERE name LIKE '%a';

-- Q5. Find employees with 3 to 6 years of experience in Mumbai
SELECT name FROM employees
WHERE experience BETWEEN 3 AND 6
AND city = 'Mumbai';

-- Q6. Find employees whose names contain the letter 'e'
SELECT name FROM employees
WHERE name LIKE '%e%';

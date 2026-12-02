
-- SQL Practice: GROUP BY and HAVING
-- Topics: GROUP BY, HAVING, COUNT, SUM, AVG, MAX

-- Q1. Find the number of employees in each city
SELECT city, COUNT(*)
FROM employees
GROUP BY city;

-- Q2. Find the average experience in each department
SELECT department, AVG(experience)
FROM employees
GROUP BY department;

-- Q3. Find departments where total salary exceeds 100000
SELECT department, SUM(salary)
FROM employees
GROUP BY department
HAVING SUM(salary) > 100000;

-- Q4. Find departments where maximum salary exceeds 80000
SELECT department, MAX(salary)
FROM employees
GROUP BY department
HAVING MAX(salary) > 80000;

-- Q5. Count employees in each department
-- considering only employees with more than 3 years of experience
SELECT department, COUNT(*)
FROM employees
WHERE experience > 3
GROUP BY department;

-- Q6. Find cities having at least 2 employees
-- and an average salary above 45000
SELECT city, COUNT(*)
FROM employees
GROUP BY city
HAVING COUNT(*) >= 2 AND AVG(salary) > 45000;

-- Q7. Find average salary in each city
-- considering only IT and HR employees
SELECT city, AVG(salary)
FROM employees
WHERE department IN ('IT', 'HR')
GROUP BY city;

-- Q8. Find departments where total salary exceeds 150000
-- considering only employees earning above 30000
SELECT department, SUM(salary)
FROM employees
WHERE salary > 30000
GROUP BY department
HAVING SUM(salary) > 150000;

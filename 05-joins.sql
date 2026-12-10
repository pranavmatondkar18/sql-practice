# SQL Practice: JOINs
# Database: SQLite
# Topics: INNER JOIN, LEFT JOIN, FULL OUTER JOIN,
# Aggregate Functions with JOINs, GROUP BY, HAVING

-- ==================================================
-- SECTION 1: INNER JOIN PRACTICE
-- ==================================================

-- Q1. Display employee names, roles and building capacities.
SELECT employees.name, employees.role, buildings.capacity
FROM employees
INNER JOIN buildings
ON employees.building = buildings.building_name;


-- Q2. Find employees working in buildings with capacity greater than 25.
SELECT employees.name, employees.role, buildings.capacity
FROM employees
INNER JOIN buildings
ON employees.building = buildings.building_name
WHERE buildings.capacity > 25;


-- Q3. Find employees working in building 1e.
SELECT employees.name, buildings.capacity
FROM employees
INNER JOIN buildings
ON employees.building = buildings.building_name
WHERE employees.building = '1e';


-- Q4. Find employees in buildings with capacity between 20 and 30.
SELECT employees.name, employees.role, buildings.capacity
FROM employees
INNER JOIN buildings
ON employees.building = buildings.building_name
WHERE buildings.capacity BETWEEN 20 AND 30;


-- Q5. Find employees in buildings with capacity below 25.
SELECT employees.name, employees.role, buildings.capacity
FROM employees
INNER JOIN buildings
ON employees.building = buildings.building_name
WHERE buildings.capacity < 25;


-- Q6. Find employees working in building 2w.
SELECT employees.name, employees.years_employed, buildings.capacity
FROM employees
INNER JOIN buildings
ON employees.building = buildings.building_name
WHERE employees.building = '2w';


-- Q7. Find employees with more than 5 years of employment.
SELECT employees.name, employees.role,
       employees.years_employed, buildings.capacity
FROM employees
INNER JOIN buildings
ON employees.building = buildings.building_name
WHERE employees.years_employed > 5;


-- Q8. Find employees in buildings with capacity greater than 20
-- and more than 5 years of employment.
SELECT employees.name, buildings.capacity, employees.years_employed
FROM employees
INNER JOIN buildings
ON employees.building = buildings.building_name
WHERE buildings.capacity > 20
AND employees.years_employed > 5;


-- Q9. Count employees working in each building.
SELECT buildings.building_name,
       COUNT(employees.name) AS employee_count
FROM employees
INNER JOIN buildings
ON employees.building = buildings.building_name
GROUP BY buildings.building_name;


-- Q10. Find buildings with average employment greater than 5 years.
SELECT buildings.building_name,
       AVG(employees.years_employed) AS average_years
FROM employees
INNER JOIN buildings
ON employees.building = buildings.building_name
GROUP BY buildings.building_name
HAVING AVG(employees.years_employed) > 5;


-- ==================================================
-- SECTION 2: LEFT JOIN AND FULL OUTER JOIN
-- ==================================================

-- Q11. Display all buildings and employee names,
-- including buildings with no employees.
SELECT buildings.building_name, employees.name
FROM buildings
LEFT JOIN employees
ON buildings.building_name = employees.building;


-- Q12. Display all employees and their building capacities,
-- including employees without an assigned building.
SELECT employees.name, employees.building, buildings.capacity
FROM employees
LEFT JOIN buildings
ON employees.building = buildings.building_name;


-- Q13. Display all buildings and employees,
-- including unmatched records from both tables.
SELECT employees.name, employees.building,
       buildings.building_name, buildings.capacity
FROM employees
FULL OUTER JOIN buildings
ON employees.building = buildings.building_name;


-- Q14. Find buildings that currently have no employees.
SELECT buildings.building_name
FROM buildings
LEFT JOIN employees
ON buildings.building_name = employees.building
WHERE employees.name IS NULL;


-- ==================================================
-- SECTION 3: MIXED JOIN REVISION
-- ==================================================

-- Q15. Display all buildings and employee names,
-- including buildings with no employees.
SELECT buildings.building_name, employees.name
FROM buildings
LEFT JOIN employees
ON buildings.building_name = employees.building;


-- Q16. Display all employees and building capacities,
-- including employees without a building.
SELECT employees.name, employees.building, buildings.capacity
FROM employees
LEFT JOIN buildings
ON employees.building = buildings.building_name;


-- Q17. Find buildings without employees.
SELECT buildings.building_name
FROM buildings
LEFT JOIN employees
ON buildings.building_name = employees.building
WHERE employees.name IS NULL;


-- Q18. Find employees not assigned to any building.
SELECT employees.name, employees.role
FROM employees
LEFT JOIN buildings
ON employees.building = buildings.building_name
WHERE buildings.building_name IS NULL;


-- Q19. Display all employees and buildings,
-- including unmatched records from both tables.
SELECT employees.name, employees.building,
       buildings.building_name, buildings.capacity
FROM employees
FULL OUTER JOIN buildings
ON employees.building = buildings.building_name;


-- Q20. Display all buildings and their employee counts,
-- including buildings with zero employees.
SELECT buildings.building_name,
       COUNT(employees.name) AS employee_count
FROM buildings
LEFT JOIN employees
ON buildings.building_name = employees.building
GROUP BY buildings.building_name;


-- Q21. Find buildings that have more than 5 employees.
SELECT buildings.building_name,
       COUNT(employees.name) AS employee_count
FROM buildings
LEFT JOIN employees
ON buildings.building_name = employees.building
GROUP BY buildings.building_name
HAVING COUNT(employees.name) > 5;


-- Q22. Find the average years of employment for each building,
-- including buildings with no employees.
SELECT buildings.building_name,
       AVG(employees.years_employed) AS avg_years
FROM buildings
LEFT JOIN employees
ON buildings.building_name = employees.building
GROUP BY buildings.building_name;


-- Q23. Find the building with the highest average years
-- of employment.
SELECT buildings.building_name,
       AVG(employees.years_employed) AS avg_years
FROM buildings
LEFT JOIN employees
ON buildings.building_name = employees.building
GROUP BY buildings.building_name
ORDER BY avg_years DESC
LIMIT 1;


-- Q24. Find the total number of employees in each building,
-- displaying only buildings with at least 6 employees.
SELECT buildings.building_name,
       COUNT(employees.name) AS employee_count
FROM buildings
LEFT JOIN employees
ON buildings.building_name = employees.building
GROUP BY buildings.building_name
HAVING COUNT(employees.name) >= 6;


-- ==================================================
-- END OF JOIN PRACTICE
-- ==================================================

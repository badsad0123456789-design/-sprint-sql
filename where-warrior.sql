-- condition-crafter.sql

-- 1. Employees with salary greater than 55000
SELECT first_name, last_name, position
FROM employees
WHERE salary > 55000
ORDER BY position DESC;

-- 2. Employees hired after '2012-06-01'
SELECT first_name, last_name, position
FROM employees
WHERE hire_date > '2012-06-01'
ORDER BY position DESC;

-- 3. Employees in department_id 2 with salary less than 100000
SELECT first_name, last_name, position
FROM employees
WHERE department_id = 2 AND salary < 100000
ORDER BY position DESC;

-- 4. Employees with position containing 'Lead'
SELECT first_name, last_name, position
FROM employees
WHERE position LIKE '%Lead%'
ORDER BY position DESC;
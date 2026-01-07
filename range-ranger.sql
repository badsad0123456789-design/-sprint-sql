-- range-ranger.sql

-- 1. Find employees with salary BETWEEN 45000 and 55000
SELECT first_name, last_name, salary, position, hire_date
FROM employees
WHERE salary BETWEEN 45000 AND 55000
ORDER BY salary ASC;

-- 2. Find employees in departments with IDs IN: 1, 3
SELECT first_name, last_name, salary, position, hire_date
FROM employees
WHERE department_id IN (1, 3)
ORDER BY salary ASC;

-- 3. Find employees hired BETWEEN '2014-01-01' and '2019-12-31'
SELECT first_name, last_name, salary, position, hire_date
FROM employees
WHERE hire_date BETWEEN '2014-01-01' AND '2019-12-31'
ORDER BY salary ASC;

-- 4. Find employees with positions IN: 'Warehouse Manager', 'Senior Researcher', 'Lead Engineer'
SELECT first_name, last_name, salary, position, hire_date
FROM employees
WHERE position IN ('Warehouse Manager', 'Senior Researcher', 'Lead Engineer')
ORDER BY salary ASC;
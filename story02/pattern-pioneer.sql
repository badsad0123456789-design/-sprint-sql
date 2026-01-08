-- pattern-pioneer.sql

-- 1. Whose first_name starts with 'M'
SELECT first_name, last_name, position, email
FROM employees
WHERE first_name LIKE 'M%'
ORDER BY position DESC;

-- 2. Whose last_name ends with 'son'
SELECT first_name, last_name, position, email
FROM employees
WHERE last_name LIKE '%son'
ORDER BY position DESC;

-- 3. Whose email contains '.w'
SELECT first_name, last_name, position, email
FROM employees
WHERE email LIKE '%.w%'
ORDER BY position DESC;

-- 4. Whose position starts with 'Senior'
SELECT first_name, last_name, position, email
FROM employees
WHERE position LIKE 'Senior%'
ORDER BY position DESC;

-- 5. Whose last_name has exactly 5 characters
SELECT first_name, last_name, position, email
FROM employees
WHERE last_name LIKE '_____'
ORDER BY position DESC;

-- 6. Whose email starts with any single character followed by 'a'
SELECT first_name, last_name, position, email
FROM employees
WHERE email LIKE '_a%'
ORDER BY position DESC;

-- 7. Whose position contains word 'Manager' anywhere
SELECT first_name, last_name, position, email
FROM employees
WHERE position LIKE '%Manager%'
ORDER BY position DESC;

-- 8. Whose last_name starts with 'M' or 'W' or 'R'
SELECT first_name, last_name, position, email
FROM employees
WHERE last_name LIKE 'M%' 
   OR last_name LIKE 'W%'
   OR last_name LIKE 'R%'
ORDER BY position DESC;

-- 9. Whose first_name has 'li' in second and third position
SELECT first_name, last_name, position, email
FROM employees
WHERE first_name LIKE '_li%'
ORDER BY position DESC;
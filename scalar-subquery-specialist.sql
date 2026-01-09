SELECT 
    first_name,
    last_name,
    AVG(salary)
FROM employees
WHERE salary <= (SELECT AVG(salary) FROM employees)
ORDER BY salary DESC;
SELECT 
    first_name,
    last_name,
    (
        SELECT name 
        FROM departments d 
        WHERE d.department_id = e.department_id
    ) AS department_name
FROM employees e
WHERE department_id = (
    SELECT department_id 
    FROM employees 
    WHERE first_name = 'Emma' AND last_name = 'Clark'
)
ORDER BY last_name DESC;
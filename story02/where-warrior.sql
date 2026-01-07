.headers
SELECT 
    first_name, 
    last_name, 
    position,
    CASE 
        WHEN salary > 55000 THEN 'Query 1'
        WHEN hire_date > '2012-06-01' THEN 'Query 2'
        WHEN department_id = 2 AND salary < 100000 THEN 'Query 3'
        WHEN position LIKE '%Lead%' THEN 'Query 4'
    END AS query_type
FROM employees
WHERE salary > 55000 
   OR hire_date > '2012-06-01'
   OR (department_id = 2 AND salary < 100000)
   OR position LIKE '%Lead%'
ORDER BY position DESC;
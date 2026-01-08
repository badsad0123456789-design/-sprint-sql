.headers ON 

SELECT DISTINCT 
    department_id AS "Dep ID",
    position AS "Position"
FROM employees
ORDER BY department_id ASC, position ASC;

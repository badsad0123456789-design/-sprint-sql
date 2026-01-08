SELECT 
    department_id,
    COUNT(*) AS employee_count,
    ROUND(AVG(salary),3) AS avarge_salary
FROM employees
GROUP BY department_id
HAVING COUNT(*) > 2 AND ANG(salary) < 75000
ORDER BY department_id;
SELECT 
    SUM(salary) AS total_salary_expenditure
FROM employees;

SELECT 
    department_id,
    SUM(salary) AS depatment_salary_expenditure
FROM employees
GROUP BY department_id
ORDER BY department_id;
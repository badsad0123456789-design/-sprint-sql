-- case-crusader.sql


SELECT 
    -- 1. full_name which consists of first_name and last_name separated by single space
    first_name || ' ' || last_name AS full_name,
    
    -- 2. salary_category based on salary
    CASE 
        WHEN salary > 75000 THEN 'High'
        WHEN salary BETWEEN 50000 AND 75000 THEN 'Medium'
        ELSE 'Low'
    END AS salary_category,
    
    -- 3. employee_type based on department_id
    CASE 
        WHEN department_id BETWEEN 1 AND 5 THEN 'Core Team'
        WHEN department_id BETWEEN 6 AND 10 THEN 'Support Team'
        ELSE 'Other Team'  -- на случай department_id вне диапазона
    END AS employee_type
    
FROM employees
ORDER BY full_name DESC;
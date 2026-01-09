SELECT 
    e.first_name,
    e.last_name,
    e.department_id,
    e.salary,
    (
        SELECT d.name 
        FROM departments d 
        WHERE d.department_id = e.department_id
    ) AS department_name
FROM employees e
WHERE e.salary > (
    -- Средняя зарплата в отделе сотрудника
    SELECT AVG(e2.salary)
    FROM employees e2
    WHERE e2.department_id = e.department_id
)
AND e.department_id IN (
    -- Отделы с бюджетом выше среднего
    SELECT d.department_id
    FROM departments d
    WHERE d.budget > (SELECT AVG(budget) FROM departments)
)
AND e.salary > (
    -- Средняя зарплата по всей компании
    SELECT AVG(salary) FROM employees
)
ORDER BY e.salary DESC;
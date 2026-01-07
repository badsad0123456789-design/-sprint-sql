
-- 1. Выбрать только first_name и last_name для сотрудников в department_id 1.
--    Отсортировать по имени (first_name) в порядке возрастания.
.headers ON 
SELECT first_name, last_name
FROM employees
WHERE department_id = 1
ORDER BY first_name ASC;

-- 2. Выбрать email как contact_info и position как job_title 
--    для сотрудников с должностью "Lead Engineer"
SELECT email AS contact_info, position AS job_title
FROM employees
WHERE position = 'Lead Engineer';

-- 3. Выбрать first_name и last_name как given_name и salary как monthly_income.
--    Отсортировать по monthly_income в порядке убывания, затем по given_name в порядке возрастания.
SELECT 
    first_name || ' ' || last_name AS given_name,
    salary AS monthly_income
FROM employees
ORDER BY monthly_income DESC, given_name ASC;

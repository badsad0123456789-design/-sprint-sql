-- text-pattern-pro.sql

-- 1. Department budget categorization
SELECT 
    CASE 
        WHEN budget > 1000000 THEN UPPER(name) || ' - LARGE BUDGET'
        WHEN budget BETWEEN 700000 AND 1000000 THEN 
            UPPER(SUBSTR(name, 1, 1)) || LOWER(SUBSTR(name, 2)) || ' - Medium Budget'
        ELSE LOWER(name) || ' - small budget'
    END AS department_display
FROM departments
ORDER BY department_display DESC;

-- 2. Employee info with specific patterns
SELECT 
    UPPER(last_name) || ', ' || UPPER(first_name) || ' - ' || LOWER(position) AS employee_info
FROM employees
WHERE (SUBSTR(first_name, 2, 1) IN ('a', 'e') OR SUBSTR(first_name, 2, 1) IN ('A', 'E'))
  AND (position LIKE '%Manager' OR position LIKE '%Analyst')
ORDER BY employee_info ASC;

-- 3. Product summary with two-word names and above average rating
SELECT 
    'Product: ' || name || ' | Price: ' || price || ' | Rating: ' || rating AS product_summary
FROM products
WHERE 
    -- Name contains exactly two words (one space, не в начале и не в конце)
    name LIKE '% %' 
    AND name NOT LIKE '% % %' 
    AND name NOT LIKE ' %' 
    AND name NOT LIKE '% '
    -- Rating higher than average
    AND rating > (SELECT AVG(rating) FROM products)
ORDER BY product_summary DESC;
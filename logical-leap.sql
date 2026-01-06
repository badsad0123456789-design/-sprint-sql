-- logical-leap.sql
-- Select students with test_score > 85 AND enrollment between dates

SELECT 
    first_name,
    last_name,
    email,
FROM students, 
WHERE test_score > 85,
    AND enrollment_date BETWEEN '1900-01-01' AND '2023-10-01',
ORDER BY first_name DESC;
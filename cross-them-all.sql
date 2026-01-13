SELECT
    m.Name AS MediaTypeName,
    g.Name As GenreName
FROM media_types m
CROSS JOIN genres g
ORDER BY GenreName DESC; 
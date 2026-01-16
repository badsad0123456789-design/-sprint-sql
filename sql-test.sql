-- SELECT
--     FirstName || ' ' || LastName AS FullName
-- FROM customers
-- ORDER BY FullName ASC;

-- SELECT 
--     TrackID,
--     Name,
--     UnitPrice
-- FROM 
--     tracks
-- ORDER BY Name DESC;

-- SELECT 
--     LastName,
--     email,
--     country
-- FROM employees
-- ORDER BY LastName ASC;
    Name,
--     UnitPrice
-- FROM tracks
-- WHERE UnitPrice > 0.99 
-- AND Name Like 'W%'
-- ORDER BY Name DESC;

-- SELECT
--     Name,
--     UnitPrice
-- FROM tracks
-- WHERE
--     name like '%love%'
-- ORDER BY Name ASC;

-- SELECT 
--     g.Name,
--     COUNT(t.TrackId) AS TrackCount
-- FROM tracks t
-- INNER JOIN genres g ON t.GenreId = g.GenreId
-- GROUP BY g.name 
-- ORDER BY DESC;

-- SELECT
--     MIN(UnitPrice) AS MinPrice,
--     MAX(UnitPrice) AS MaxPrice,
--     ROUND(AVG(UnitPrice),2) AS AvgPrice,
--     COUNT(DISTINCT UnitPrice) AS PriceOptions
-- FROM
--     tracks;ORDER BY Minutes DESC;

-- SELECT 
--     Name,
--     UnitPrice
-- FROM tracks
-- WHERE UnitPrice > 0.99 
-- AND Name Like 'W%'
-- ORDER BY Name DESC;

-- SELECT
--     Name,
--     UnitPrice
-- FROM tracks
-- WHERE
--     name like '%love%'
-- ORDER BY Name ASC;

-- SELECT 
--     g.Name,
--     COUNT(t.TrackId) AS TrackCount
-- FROM tracks t
-- INNER JOIN genres g ON t.GenreId = g.GenreId
-- GROUP BY g.name 
-- ORDER BY DESC;

-- SELECT
--     MIN(UnitPrice) AS MinPrice,
--     MAX(UnitPrice) AS MaxPrice,
--     ROUND(AVG(UnitPrice),2) AS AvgPrice,
--     COUNT(DISTINCT UnitPrice) AS PriceOptions
-- FROM
--     tracks;
SELECT 
    Name,
    COUNT(TrackId) AS TrackCount
FROM tracks 
WHERE Composer IS NOT NULL
GROUP BY Composer
HAVING TrackCount > 10 
ORDER BY TrackCount DESC;

SELECT 
    t.name AS TrackName,
    t.UnitPrice AS TrackPrice,
    g.Genre AS Genre  
FROM tracks t
JOIN genres g ON t.GenreId = g.GenreId
WHERE t.UnitPrice > (SELECT AVG(UnitPrice) FROM tracks) 
ORDER BY TrackPrice DESC;

SELECT
    t.Name AS TrackName,
    g.Name AS Genre,
    t.UnitPrice AS TrackPrice
FROM tracks t 
JOIN genres g ON t.GenreId = g.GenreId
WHERE t.UnitPrice = (
    SELECT MAX(UnitPrice)
    FROM tracks AS sub
    WHERE sub.GenreId = t.GenreId
)
ORDER BY Genre, TrackName ASC;

SELECT
    Composer AS ComposerName,
    COUNT(TrackId) AS TrackCount,
    COUNT (DISTINCT GenreId) AS GenreCount
FROM tracks
WHERE Composer IS NOT NULL
GROUP BY Composer
HAVING GenreCount > 1 
ORDER BY GenreCount DESC;

SELECT 
    al.title AS AlbumTitle,
    ar.Name AS Artist,
    COUNT(t.TrackId) AS TrackCount,
    ROUND(SUM(UnitPrice),2) AS TotalPrice 
FROM albums al
INNER JOIN artists ar ON al.ArtistId = ar.ArtistId
INNER JOIN tracks t ON al.AlbumId = t.AlbumId
WHERE AlbumId > 5
ORDER BY TrackCount DESC 
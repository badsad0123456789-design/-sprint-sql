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

SELECT 
    p.Name AS Playlist,
    g.Name AS Genre,
    COUNT(t.TrackId) AS TrackCount 
FROM playlists
INNER JOIN playlist_track pt ON p.PlaylistId = pt.PlaylistId
INNER JOIN tracks t ON pt.TrackId = t.TrackId
INNER JOIN genres g ON t.GenreId = g.GenreId  
GROUP BY Playlist
HAVING COUNT(P)
ORDER BY Playlist ASC, TrackCount DESC;

SELECT 
    p.Name AS PlaylistName,
    COUNT(DISTINCT al.ArtistId) AS ArtistCount,
    COUNT(DISTINCT g.GenreId) AS GenreCount,
    MAX(t.UnitPrice) AS MaxPrice,
    SUM(t.Milliseconds) / 3600000.0 AS Hours
FROM playlists
JOIN playlist_track pt ON p.PlaylistId = pt.PlaylistId
JOIN tracks t ON pt.TrackId = t.TrackId
JOIN albums al ON t.AlbumId = al.AlbumId
GROUP BY  p.PlaylistName, p.Name 
HAVING GenreCount > 2
ORDER BY ArtistCount Desc;

SELECT 
    ar.Name AS ArtistName,
    t.Name AS TopTrack,
    t.UnitPrice AS TrackPrice,
    sub.TotalRevenue
FROM artists ar
JOIN albums al ON ar.ArtistId = al.ArtistId
JOIN tracks t ON al.AlbumId = t.AlbumId
JOIN (
    -- Подзапрос: считаем общую выручку для каждого артиста
    SELECT al2.ArtistId, ROUND(SUM(ii.UnitPrice * ii.Quantity), 2) AS TotalRevenue
    FROM albums al2
    JOIN tracks t2 ON al2.AlbumId = t2.AlbumId
    JOIN invoice_items ii ON t2.TrackId = ii.TrackId
    GROUP BY al2.ArtistId
    HAVING SUM(ii.UnitPrice * ii.Quantity) > 50
) sub ON ar.ArtistId = sub.ArtistId
WHERE t.UnitPrice = (
    -- Подзапрос: находим максимальную цену трека именно для ЭТОГО артиста
    SELECT MAX(t3.UnitPrice)
    FROM tracks t3
    JOIN albums al3 ON t3.AlbumId = al3.AlbumId
    WHERE al3.ArtistId = ar.ArtistId
)
ORDER BY TotalRevenue DESC;
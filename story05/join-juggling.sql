SELECT
    t.Name AS TrackName,
    al.Title As AlbumTitle,
    ar.Name AS ArtistName,
    g.Name AS GenreName,
    m.Name AS MediaTypeName 
FROM tracks t
INNER JOIN albums al ON t.AlbumId = al.AlbumId
INNER JOIN artists ar ON al.ArtistId = ar.ArtistId
INNER JOIN genres g ON t.GenreId = g.GenreId
INNER JOIN media_types m ON t.MediaTypeId = m.MediaTypeId
WHERE g.Name LIKE '%Rock%' 
    AND t.Milliseconds >= 600000
ORDER BY g.Name DESC;

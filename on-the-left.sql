SELECT
    ar.ArtistId,
    ar.Name
FROM artists ar
LEFT JOIN albums al ON ar.ArtistId = al.ArtistId
WHERE al.AlbumId IS NULL 
ORDER BY ar.Name DESC;
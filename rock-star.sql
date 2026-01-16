SELECT
    art.Name,
    COUNT(DISTINCT t.TrackId) AS TrackCount,
    COUNT(DISTINCT t.AlbumId) AS AlbumCount,
    COUNT(DISTINCT pt.PlaylistId) AS PlaylistCount,
    ROUND(SUM(ii.UnitPrice * ii.Quantity), 2) AS TotalRevenue,
    ROUND(AVG(t.UnitPrice), 2) AS AverageTrackPrice,
    (
        SELECT t_inner.Name
        FROM tracks t_inner
        JOIN invoice_items ii_inner ON t_inner.TrackId = ii_inner.TrackId
        JOIN albums a_inner ON t_inner.AlbumId = a_inner.AlbumId
        WHERE a_inner.ArtistId = art.ArtistId
        GROUP BY t_inner.TrackId
        ORDER BY SUM(ii_inner.Quantity) DESC
        LIMIT 1
    ) AS TopTrack
FROM
    artists art
JOIN
    albums alb ON art.ArtistId = alb.ArtistId
JOIN
    tracks t ON alb.AlbumId = t.AlbumId
LEFT JOIN
    playlist_track pt ON t.TrackId = pt.TrackId
LEFT JOIN
    invoice_items ii ON t.TrackId = ii.TrackId
WHERE
    t.TrackId IS NOT NULL
GROUP BY
    art.ArtistId, art.Name
HAVING
    COUNT(DISTINCT t.TrackId) >= 1
ORDER BY
    TotalRevenue DESC
LIMIT 50;

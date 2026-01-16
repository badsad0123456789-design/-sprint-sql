WITH avg_prices AS (
    SELECT GenreId, AVG(UnitPrice) AS AvgPrice
    FROM tracks
    GROUP BY GenreId
)
SELECT 
    t.Name AS TrackName,
    t.Milliseconds / 1000 AS Seconds,
    t.UnitPrice AS TrackPrice,
    g.Name AS GenreName,
    COUNT(ii.InvoiceLineId) AS PurchaseCount
FROM tracks t
JOIN genres g ON t.GenreId = g.GenreId
JOIN invoice_items ii ON t.TrackId = ii.TrackId
JOIN avg_prices ap ON t.GenreId = ap.GenreId
WHERE 
    t.Milliseconds > 300000
    AND g.Name != 'Heavy Metal'
    AND t.UnitPrice > ap.AvgPrice
GROUP BY t.TrackId, g.Name
HAVING COUNT(ii.InvoiceLineId) >= 2
ORDER BY PurchaseCount DESC, TrackPrice DESC;
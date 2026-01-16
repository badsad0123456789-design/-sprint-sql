SELECT 
c.FirstName, 
c.LastName, 
count(DISTINCT t.AlbumId) AS "AlbumsCount", 
count(DISTINCT n.TrackId) AS "TracksCount", 
sum(i.Total) AS "TotalSpent" 
FROM customers c

INNER JOIN invoices i ON c.CustomerId = i.CustomerId 
INNER JOIN invoice_items n USING (InvoiceId)
INNER JOIN tracks t USING (TrackId)

GROUP BY c.CustomerId
HAVING TotalSpent > (SELECT AVG(total) FROM invoices) 
AND COUNT(DISTINCT t.AlbumId) >= 3
ORDER BY TotalSpent DESC;

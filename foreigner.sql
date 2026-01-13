SELECT 
    c.CustomerId,
    c.FirstName || " " || c.LastName AS CustomerName,
    e.FirstName || " " || e.LastName AS SupportRepName,
    e.Title AS SupportRepTitle 
FROM customers c
INNER JOIN
    employees e ON c.SupportRepId = e.EmployeeId
ORDER BY CustomerName ASC;

SELECT 
    i.InvoiceId,
    i.InvoiceDate,
    c.FirstName || " " || c.LastName AS CustomerName
FROM invoices i
INNER JOIN 
    Customers c ON  i.CustomerId = c.CustomerId
ORDER BY CustomerName DESC;

SELECT 
    t.TrackId,
    t.Name AS TrackName,
    l.Title AS AlbumTitle,
    a.Name AS ArtistName
FROM artists a
INNER JOIN 
    albums l ON a.ArtistId = l.ArtistId
INNER JOIN 
    tracks t ON t.AlbumId = l.AlbumId
ORDER BY TrackName DESC;

SELECT 
    k.InvoiceLineId,
    t.Name AS TrackName,
    l.Title AS AlbumTitle,
    a.Name AS ArtistName
FROM invoice_items k
INNER JOIN 
    tracks t ON  k.TrackId = t.TrackId
INNER JOIN
    invoices i ON k.InvoiceId = i.InvoiceId
INNER JOIN
    albums l ON t.AlbumId = l.AlbumId
INNER JOIN 
    artists a ON a.ArtistId = l.ArtistId
ORDER BY AlbumTitle ASC;

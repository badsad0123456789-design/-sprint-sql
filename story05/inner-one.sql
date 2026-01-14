SELECT 
    e.FirstName || " " || e.LastName AS EmployeeName,
    c.FirstName || " " || c.LastName AS CustomerName,
    i.InvoiceId,
    i.InvoiceDate,
    t.Name AS TrackName,
    al.Title As AlbumTitle,
    ar.Name AS ArtistName,
    g.Name AS GenreName,
    m.Name AS MediaTypeName 
FROM employees e
INNER JOIN customers c ON e.EmployeeId = c.SupportRepId
INNER JOIN invoices i ON c.CustomerId = i.CustomerId
INNER JOIN invoice_items il ON i.InvoiceId = il.InvoiceId
INNER JOIN tracks t ON il.TrackId = t.TrackId
INNER JOIN albums al ON t.AlbumId = al.AlbumId
INNER JOIN artists ar ON al.ArtistId = ar.ArtistId
INNER JOIN media_types m ON t.MediaTypeId = m.MediaTypeId
INNER JOIN genres g ON t.GenreId = g.GenreId
ORDER BY EmployeeName, CustomerName, InvoiceDate;

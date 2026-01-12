SELECT 
    c.FirstName,
    c.LastName,
    i.InvoiceId
FROM Customers c
INNER JOIN invoices i ON c.CustomerId = i.CustomerId
ORDER BY c.FirstName ASC;
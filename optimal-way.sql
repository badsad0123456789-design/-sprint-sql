SELECT
    c.FirstName || ' ' || c.LastName AS CustomerName,
    COUNT(DISTINCT i.InvoiceId) AS PurchaseCount,
    ROUND(SUM(i.Total), 2) AS TotalSpent,
    ROUND(AVG(i.Total), 2) AS AveragePerPurchase,
    strftime('%Y-%m-%d', MIN(i.InvoiceDate)) AS FirstPurchaseDate,
    strftime('%Y-%m-%d', MAX(i.InvoiceDate)) AS LastPurchaseDate,
    COUNT(DISTINCT ii.TrackId) AS UniqueTrackCount,
    ROUND(MAX(i.total), 2) AS LargestPurchase
FROM
    Customers c
JOIN
    Invoices i ON c.CustomerId = i.CustomerId
JOIN
    Invoice_Items ii ON i.InvoiceId = ii.InvoiceId
GROUP BY
    c.CustomerId
HAVING
    COUNT(i.InvoiceId) >= 2
ORDER BY
    TotalSpent DESC
LIMIT 58;
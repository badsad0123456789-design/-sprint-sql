SELECT 
    strftime('%Y-%m', i.InvoiceDate) AS YearAndMonth,
    g.Name AS Genre,
    ROUND(SUM(ii.UnitPrice * ii.Quantity), 2) AS TotalSales,
    COUNT(DISTINCT i.CustomerId) AS UniqueCustomers,
    ROUND(SUM(ii.UnitPrice * ii.Quantity) / SUM(ii.Quantity), 2) AS AveragePerSale,
    SUM(ii.Quantity) AS TracksSold,
    ROUND((SUM(ii.UnitPrice * ii.Quantity) / 
          (SELECT SUM(i2.UnitPrice * i2.Quantity) 
           FROM invoice_items i2
           JOIN invoices inv ON i2.InvoiceId = inv.InvoiceId
           WHERE strftime('%Y-%m', inv.InvoiceDate) = strftime('%Y-%m', i.InvoiceDate))) * 100, 2) AS GenreSharePercent
FROM invoices i
JOIN invoice_items ii ON i.InvoiceId = ii.InvoiceId
JOIN tracks t ON ii.TrackId = t.TrackId
JOIN genres g ON t.GenreId = g.GenreId
GROUP BY YearAndMonth, g.Name
HAVING COUNT(DISTINCT i.CustomerId) >= 2
ORDER BY YearAndMonth DESC, TotalSales DESC;
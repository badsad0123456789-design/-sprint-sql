SELECT
    i.InvoiceId,
    i.InvoiceDate,
    il.TrackId,
    il.UnitPrice,
    il.Quantity
FROM invoices i
INNER JOIN invoice_items il USING(InvoiceId) 
ORDER BY UnitPrice DESC; 
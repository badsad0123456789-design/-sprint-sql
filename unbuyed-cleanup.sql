DELETE 
FROM tracks
WHERE UnitPrice > 0.99 
AND TrackId NOT IN (SELECT TrackId FROM invoice_items)
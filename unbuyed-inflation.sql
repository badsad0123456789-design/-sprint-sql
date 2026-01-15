UPDATE tracks 
SET UnitPrice = UnitPrice * 1.10
WHERE 
    Milliseconds > 360000
    AND TrackId NOT IN (SELECT TrackId FROM invoice_ithems);
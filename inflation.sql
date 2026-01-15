UPDATE tracks
SET UnitPrice = 10.99
WHERE GenreId = (SELECT GenreId FROM genres WHERE Name = 'Classical')
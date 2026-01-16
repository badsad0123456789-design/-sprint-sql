BEGIN TRANSACTION;

INSERT INTO artists (Name) VALUES ('Acquired Records');

UPDATE albums 
SET ArtistId = (SELECT ArtistId FROM artists WHERE Name = 'Acquired Records')
WHERE ArtistId IN 
    (SELECT ArtistId 
     FROM albums 
     GROUP BY ArtistId 
     HAVING COUNT(AlbumId) < 2);

UPDATE tracks 
SET UnitPrice = UnitPrice * 0.8
WHERE AlbumId IN (SELECT AlbumId FROM albums WHERE ArtistId = (SELECT ArtistId FROM artists WHERE Name = 'Acquired Records'));

DELETE FROM artists
WHERE ArtistId IN (
    SELECT ArtistId
    FROM albums
    GROUP BY ArtistId
    HAVING COUNT(AlbumId) < 2
    AND ArtistId NOT IN (SELECT ArtistId FROM artists WHERE Name = 'Acquired Records')
);

COMMIT;

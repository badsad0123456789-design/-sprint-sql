DELETE FROM playlist_track
WHERE TrackId IN (
    SELECT TrackId FROM tracks
    WHERE MediaTypeID = (SELECT MediaTypeID FROM media_types WHERE Name = 'MPEG audio file')
);

DELETE FROM invoice_items
WHERE TrackId IN (
    SELECT TrackId FROM tracks
    WHERE MediaTypeID = (SELECT MediaTypeID FROM media_types WHERE Name = 'MPEG audio file')
);

DELETE FROM tracks
WHERE MediaTypeID = (SELECT MediaTypeID FROM media_types WHERE Name = 'MPEG audio file');

DELETE FROM media_types
WHERE Name = 'MPEG audio file';

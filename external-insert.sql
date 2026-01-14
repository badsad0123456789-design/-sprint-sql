INSERT INTO playlist_track (PlaylistId, TrackId)
SELECT 
    (SELECT PlaylistId FROM playlists WHERE Name = 'Classical'),
    TrackId
FROM tracks 
WHERE (SELECT GenreId FROM genres WHERE Name = 'Rock')
AND Milliseconds > 300000;
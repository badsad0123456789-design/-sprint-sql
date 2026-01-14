INSERT INTO playlist_track (PlaylistId, TrackId)
SELECT 
    (SELECT PlaylistId FROM playlists WHERE Name = 'Classical'), 
    t.TrackId
FROM tracks t
WHERE t.GenreId = (SELECT GenreId FROM genres WHERE Name = 'Rock')
  AND t.Milliseconds > 300000
  AND NOT EXISTS (
      /* Проверка: нет ли уже такой связки в таблице */
      SELECT 1 
      FROM playlist_track pt 
      WHERE pt.PlaylistId = (SELECT PlaylistId FROM playlists WHERE Name = 'Classical')
        AND pt.TrackId = t.TrackId
  );
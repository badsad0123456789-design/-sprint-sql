SELECT
    p.Name AS PlaylistName,
    t.Name AS TrackName
FROM playlist_track pt
INNER JOIN playlists p ON pt.PlaylistId = p.PlaylistId
INNER JOIN tracks t ON pt.TrackId = t.TrackId
ORDER BY PlaylistName, TrackName;
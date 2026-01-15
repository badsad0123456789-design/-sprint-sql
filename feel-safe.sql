BEGIN TRANSACTION;

-- 1. Добавляем новый жанр
INSERT INTO genres (Name) 
VALUES ('Podcast');

-- 2. Удаляем пустые плейлисты (которых нет в таблице связей)
DELETE FROM playlists
WHERE PlaylistId NOT IN (SELECT DISTINCT PlaylistId FROM playlist_track);

-- 3. Добавляем новый альбом
INSERT INTO albums (Title, ArtistId)
VALUES ('Witcher', 7);

COMMIT;
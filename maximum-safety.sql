BEGIN TRANSACTION;

-- 1. Создаем новый лейбл
INSERT INTO artists (Name) 
VALUES ('Acquired Records');

-- 2. Сначала даем скидку (пока треки еще привязаны к старым владельцам)
UPDATE tracks
SET UnitPrice = UnitPrice * 0.8
WHERE AlbumId IN (
    SELECT AlbumId 
    FROM albums 
    WHERE ArtistId IN (
        -- Находим артистов, у которых 1 или 0 альбомов
        SELECT ArtistId FROM albums GROUP BY ArtistId HAVING COUNT(*) < 2
    )
);

-- 3. Теперь переносим альбомы к новому владельцу
UPDATE albums
SET ArtistId = (SELECT ArtistId FROM artists WHERE Name = 'Acquired Records')
WHERE ArtistId IN (
    SELECT ArtistId FROM albums GROUP BY ArtistId HAVING COUNT(*) < 2
);

-- 4. Удаляем "опустошенных" артистов
-- Логика: если ID артиста больше не встречается в таблице albums, значит он пуст.
DELETE FROM artists
WHERE ArtistId NOT IN (SELECT DISTINCT ArtistId FROM albums)
AND Name != 'Acquired Records'; -- ВАЖНО: Не удалить самого себя!

COMMIT;
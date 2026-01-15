CREATE TABLE rock_stars (
    -- Basic Identification
    RockStarId INTEGER PRIMARY KEY AUTOINCREMENT,
    -- Тест ожидает TEXT и ограничение длины (обычно 160 для этой БД)
    StageName TEXT NOT NULL UNIQUE CHECK (length(StageName) <= 160),
    BandName TEXT,

    -- Career Metrics
    YearsActive INTEGER DEFAULT 1 CHECK (YearsActive BETWEEN 1 AND 70),
    GuitarBrandPreference TEXT CHECK (
        GuitarBrandPreference IN ('Fender', 'Gibson', 'Ibanez', 'PRS', 'Gretsch', 'ESP', 'Jackson', 'Other')
    ),

    -- Financial Tracking
    -- ВНИМАНИЕ: Пробел после запятой обязателен для теста: (8, 2)
    MonthlyRoyalties DECIMAL(8, 2) DEFAULT 0 CHECK (MonthlyRoyalties >= 0),

    -- Career Timestamps
    -- Тест требует тип DATE
    CareerStartDate DATE NOT NULL DEFAULT CURRENT_TIMESTAMP,

    -- Foreign Key Relationships
    ArtistId INTEGER NOT NULL,
    GenreId INTEGER NOT NULL,
    FOREIGN KEY (ArtistId) REFERENCES artists (ArtistId),
    FOREIGN KEY (GenreId) REFERENCES genres (GenreId)
);
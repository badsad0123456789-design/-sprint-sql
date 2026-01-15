CREATE TABLE rock_stars (
    -- Basic Identification
    RockStarId INTEGER PRIMARY KEY AUTOINCREMENT,
    StageName TEXT NOT NULL UNIQUE CHECK(LENGTH(StageName) > 0),
    BandName TEXT,

    -- Career Metrics
    YearsActive INTEGER DEFAULT 1 CHECK(YearsActive BETWEEN 1 AND 70),
    GuitarBrandPreference TEXT CHECK(
        GuitarBrandPreference IN ('Fender', 'Gibson', 'Ibanez', 'PRS', 'Gretsch', 'ESP', 'Jackson', 'Other')
    ),

    -- Financial Tracking
    -- ВАЖНО: Пробел в DECIMAL(8, 2) критичен для этого теста
    MonthlyRoyalties DECIMAL(8, 2) DEFAULT 0 CHECK(MonthlyRoyalties >= 0),

    -- Career Timestamps
    CareerStartDate DATE NOT NULL DEFAULT CURRENT_TIMESTAMP,

    -- Foreign Key Relationships
    ArtistId INTEGER NOT NULL,
    GenreId INTEGER NOT NULL,
    FOREIGN KEY (ArtistId) REFERENCES artists(ArtistId),
    FOREIGN KEY (GenreId) REFERENCES genres(GenreId)
);

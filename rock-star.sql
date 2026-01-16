
CREATE TABLE rock_stars (
    RockStarId INTEGER PRIMARY KEY AUTOINCREMENT,
    StageName TEXT NOT NULL UNIQUE CHECK (LENGTH(StageName)<=1),
    BandName TEXT,
    YearsActive INTEGER DEFAULT 1 CHECK (YearsActive BETWEEN 1 AND 70),
    GuitarBrandPreference TEXT CHECK (GuitarBrandPreference IN ('Fender', 'Gibson', 'Ibanez', 'PRS', 'Gretsch', 'ESP', 'Jackson', 'Other')), 
    MonthlyRoyalties DECIMAL(8, 2) CHECK(MonthlyRoyalties >= 0) DEFAULT 0,
    CareerStartDate DATE NOT NULL DEFAULT CURRENT_TIME,
    ArtistId INTEGER NOT NULL,
    GenreId INTEGER NOT NULL,
    FOREIGN KEY (ArtistId) REFERENCES artists (ArtistId),
    FOREIGN KEY (GenreId) REFERENCES genres (GenreId)
);
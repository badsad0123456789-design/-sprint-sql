CREATE TABLE rock_stars (
    -- Basic Identification
    RockStarId INTEGER PRIMARY KEY AUTOINCREMENT,
    StageName NVARCHAR(255) NOT NULL UNIQUE,
    BandName NVARCHAR(255),

    -- Career Metrics
    YearsActive INTEGER DEFAULT 1 CHECK (YearsActive BETWEEN 1 AND 70),
    GuitarBrandPreference NVARCHAR(50) CHECK (
        GuitarBrandPreference IN ('Fender', 'Gibson', 'Ibanez', 'PRS', 'Gretsch', 'ESP', 'Jackson', 'Other')
    ),

    -- Financial Tracking
    MonthlyRoyalties DECIMAL(8,2) DEFAULT 0 CHECK (MonthlyRoyalties >= 0),

    -- Career Timestamps
    CareerStartDate DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    -- Foreign Key Relationships
    ArtistId INTEGER NOT NULL,
    GenreId INTEGER NOT NULL,
    FOREIGN KEY (ArtistId) REFERENCES artists(ArtistId),
    FOREIGN KEY (GenreId) REFERENCES genres(GenreId)
);
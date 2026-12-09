PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS leagues (
    league_id INTEGER PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE CHECK (length(name) <= 50),
    country VARCHAR(40) NOT NULL CHECK (length(country) <= 40),
    tier INTEGER NOT NULL CHECK (tier BETWEEN 1 AND 5)
);

CREATE TABLE IF NOT EXISTS clubs (
    club_id INTEGER PRIMARY KEY,
    name VARCHAR(50) NOT NULL CHECK (length(name) <= 50),
    league_id INTEGER NOT NULL REFERENCES leagues(league_id),
    city VARCHAR(40) NOT NULL CHECK (length(city) <= 40),
    stadium VARCHAR(60) NOT NULL CHECK (length(stadium) <= 60),
    founded INTEGER NOT NULL CHECK (founded BETWEEN 1800 AND 2100),
    UNIQUE (league_id, name)
);

CREATE TABLE IF NOT EXISTS nations (
    nation_id INTEGER PRIMARY KEY,
    name VARCHAR(40) NOT NULL UNIQUE CHECK (length(name) <= 40),
    confederation VARCHAR(10) NOT NULL
        CHECK (confederation IN ('UEFA', 'CONMEBOL', 'CONCACAF', 'CAF', 'AFC', 'OFC'))
);

CREATE TABLE IF NOT EXISTS players (
    player_id INTEGER PRIMARY KEY,
    first_name VARCHAR(40) NOT NULL CHECK (length(first_name) <= 40),
    last_name VARCHAR(40) NOT NULL CHECK (length(last_name) <= 40),
    date_of_birth DATE NOT NULL CHECK (date(date_of_birth) IS NOT NULL),
    nation_id INTEGER NOT NULL REFERENCES nations(nation_id),
    club_id INTEGER NOT NULL REFERENCES clubs(club_id),
    position VARCHAR(3) NOT NULL CHECK (position IN ('GK', 'DEF', 'MID', 'FWD')),
    shirt_number INTEGER NOT NULL CHECK (shirt_number BETWEEN 1 AND 99),
    preferred_foot VARCHAR(5) NOT NULL
        CHECK (preferred_foot IN ('Left', 'Right', 'Both')),
    height_cm INTEGER NOT NULL CHECK (height_cm BETWEEN 150 AND 220),
    market_value_eur INTEGER NOT NULL CHECK (market_value_eur >= 0),
    image_path VARCHAR(100) NOT NULL CHECK (length(image_path) <= 100)
);

CREATE TABLE IF NOT EXISTS season_stats (
    stat_id INTEGER PRIMARY KEY,
    player_id INTEGER NOT NULL REFERENCES players(player_id) ON DELETE CASCADE,
    season VARCHAR(7) NOT NULL
        CHECK (
            length(season) = 7
            AND season GLOB '[0-9][0-9][0-9][0-9]/[0-9][0-9]'
        ),
    appearances INTEGER NOT NULL CHECK (appearances >= 0),
    minutes INTEGER NOT NULL CHECK (minutes >= 0),
    goals INTEGER NOT NULL CHECK (goals >= 0),
    assists INTEGER NOT NULL CHECK (assists >= 0),
    yellow_cards INTEGER NOT NULL CHECK (yellow_cards >= 0),
    red_cards INTEGER NOT NULL CHECK (red_cards >= 0),
    UNIQUE (player_id, season)
);

CREATE INDEX IF NOT EXISTS idx_players_position ON players(position);
CREATE INDEX IF NOT EXISTS idx_players_club_id ON players(club_id);
CREATE INDEX IF NOT EXISTS idx_players_nation_id ON players(nation_id);
CREATE INDEX IF NOT EXISTS idx_players_last_name ON players(last_name COLLATE NOCASE);
CREATE INDEX IF NOT EXISTS idx_season_stats_season ON season_stats(season);
CREATE INDEX IF NOT EXISTS idx_season_stats_player_season
    ON season_stats(player_id, season);

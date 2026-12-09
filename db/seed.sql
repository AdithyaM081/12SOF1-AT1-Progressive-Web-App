INSERT OR IGNORE INTO leagues (league_id, name, country, tier) VALUES
    (1, 'Premier League', 'England', 1),
    (2, 'La Liga', 'Spain', 1),
    (3, 'Bundesliga', 'Germany', 1),
    (4, 'Serie A', 'Italy', 1),
    (5, 'Ligue 1', 'France', 1);

INSERT OR IGNORE INTO clubs (club_id, name, league_id, city, stadium, founded) VALUES
    (1, 'Arsenal', 1, 'London', 'Emirates Stadium', 1886),
    (2, 'Real Madrid', 2, 'Madrid', 'Santiago Bernabéu', 1902),
    (3, 'Bayern Munich', 3, 'Munich', 'Allianz Arena', 1900),
    (4, 'Inter Milan', 4, 'Milan', 'San Siro', 1908),
    (5, 'Paris Saint-Germain', 5, 'Paris', 'Parc des Princes', 1970);

INSERT OR IGNORE INTO nations (nation_id, name, confederation) VALUES
    (1, 'Spain', 'UEFA'),
    (2, 'France', 'UEFA'),
    (3, 'Norway', 'UEFA'),
    (4, 'England', 'UEFA'),
    (5, 'Belgium', 'UEFA'),
    (6, 'Uruguay', 'CONMEBOL'),
    (7, 'Germany', 'UEFA'),
    (8, 'Canada', 'CONCACAF'),
    (9, 'Portugal', 'UEFA'),
    (10, 'Switzerland', 'UEFA'),
    (11, 'Italy', 'UEFA'),
    (12, 'Argentina', 'CONMEBOL'),
    (13, 'Brazil', 'CONMEBOL'),
    (14, 'Senegal', 'CAF');

INSERT OR IGNORE INTO players (
    player_id, first_name, last_name, date_of_birth, nation_id, club_id,
    position, shirt_number, preferred_foot, height_cm, market_value_eur, image_path
) VALUES
    (1, 'David', 'Raya', '1995-09-15', 1, 1, 'GK', 22, 'Right', 183, 35000000, ''),
    (2, 'William', 'Saliba', '2001-03-24', 2, 1, 'DEF', 2, 'Right', 192, 80000000, ''),
    (3, 'Martin', 'Ødegaard', '1998-12-17', 3, 1, 'MID', 8, 'Left', 178, 80000000, ''),
    (4, 'Bukayo', 'Saka', '2001-09-05', 4, 1, 'FWD', 7, 'Left', 178, 150000000, ''),
    (5, 'Thibaut', 'Courtois', '1992-05-11', 5, 2, 'GK', 1, 'Left', 200, 25000000, ''),
    (6, 'Antonio', 'Rüdiger', '1993-03-03', 7, 2, 'DEF', 22, 'Right', 190, 25000000, ''),
    (7, 'Federico', 'Valverde', '1998-07-22', 6, 2, 'MID', 8, 'Right', 182, 130000000, ''),
    (8, 'Kylian', 'Mbappé', '1998-12-20', 2, 2, 'FWD', 9, 'Right', 178, 180000000, ''),
    (9, 'Manuel', 'Neuer', '1986-03-27', 7, 3, 'GK', 1, 'Right', 193, 4000000, ''),
    (10, 'Dayot', 'Upamecano', '1998-10-27', 2, 3, 'DEF', 2, 'Right', 186, 50000000, ''),
    (11, 'Jamal', 'Musiala', '2003-02-26', 7, 3, 'MID', 42, 'Right', 184, 140000000, ''),
    (12, 'Harry', 'Kane', '1993-07-28', 4, 3, 'FWD', 9, 'Right', 188, 100000000, ''),
    (13, 'Yann', 'Sommer', '1988-12-17', 10, 4, 'GK', 1, 'Right', 183, 3000000, ''),
    (14, 'Alessandro', 'Bastoni', '1999-04-13', 11, 4, 'DEF', 95, 'Left', 190, 80000000, ''),
    (15, 'Nicolò', 'Barella', '1997-02-07', 11, 4, 'MID', 23, 'Right', 172, 80000000, ''),
    (16, 'Lautaro', 'Martínez', '1997-08-22', 12, 4, 'FWD', 10, 'Right', 174, 100000000, ''),
    (17, 'Gianluigi', 'Donnarumma', '1999-02-25', 11, 5, 'GK', 1, 'Right', 196, 40000000, ''),
    (18, 'Marquinhos', 'Corrêa', '1994-05-14', 13, 5, 'DEF', 5, 'Right', 183, 50000000, ''),
    (19, 'Vitinha', 'Ferreira', '2000-02-13', 9, 5, 'MID', 17, 'Right', 172, 60000000, ''),
    (20, 'Ousmane', 'Dembélé', '1997-05-15', 2, 5, 'FWD', 10, 'Left', 178, 60000000, '');

INSERT OR IGNORE INTO season_stats (
    stat_id, player_id, season, appearances, minutes, goals, assists, yellow_cards, red_cards
) VALUES
    (1, 1, '2025/26', 20, 1800, 0, 0, 1, 0),
    (2, 2, '2025/26', 19, 1710, 1, 0, 3, 0),
    (3, 3, '2025/26', 18, 1500, 4, 5, 2, 0),
    (4, 4, '2025/26', 20, 1700, 8, 6, 2, 0),
    (5, 5, '2025/26', 18, 1620, 0, 0, 0, 0),
    (6, 6, '2025/26', 17, 1500, 1, 0, 4, 0),
    (7, 7, '2025/26', 20, 1700, 5, 4, 3, 0),
    (8, 8, '2025/26', 19, 1600, 15, 3, 1, 0),
    (9, 9, '2025/26', 16, 1440, 0, 0, 0, 0),
    (10, 10, '2025/26', 18, 1600, 1, 0, 3, 0),
    (11, 11, '2025/26', 19, 1500, 7, 5, 2, 0),
    (12, 12, '2025/26', 20, 1750, 14, 4, 2, 0),
    (13, 13, '2025/26', 19, 1710, 0, 0, 1, 0),
    (14, 14, '2025/26', 20, 1800, 2, 1, 3, 0),
    (15, 15, '2025/26', 18, 1500, 4, 6, 4, 0),
    (16, 16, '2025/26', 20, 1650, 12, 3, 2, 0),
    (17, 17, '2025/26', 17, 1530, 0, 0, 1, 0),
    (18, 18, '2025/26', 20, 1800, 1, 0, 2, 0),
    (19, 19, '2025/26', 19, 1600, 3, 7, 2, 0),
    (20, 20, '2025/26', 18, 1400, 6, 5, 1, 0);

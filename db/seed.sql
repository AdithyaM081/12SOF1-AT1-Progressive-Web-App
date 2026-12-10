INSERT OR IGNORE INTO leagues (league_id, name, country, tier) VALUES
    (1, 'Premier League', 'England', 1),
    (2, 'La Liga', 'Spain', 1),
    (3, 'Bundesliga', 'Germany', 1),
    (5, 'Ligue 1', 'France', 1);

INSERT OR IGNORE INTO clubs (club_id, name, league_id, city, stadium, founded) VALUES
    (1, 'Arsenal', 1, 'London', 'Emirates Stadium', 1886),
    (2, 'Real Madrid', 2, 'Madrid', 'Santiago Bernabéu', 1902),
    (3, 'Bayern Munich', 3, 'Munich', 'Allianz Arena', 1900),
    (5, 'Paris Saint-Germain', 5, 'Paris', 'Parc des Princes', 1970),
    (6, 'Liverpool', 1, 'Liverpool', 'Anfield', 1892),
    (7, 'Manchester City', 1, 'Manchester', 'Etihad Stadium', 1880),
    (8, 'Barcelona', 2, 'Barcelona', 'Estadi Olímpic Lluís Companys', 1899),
    (9, 'Atlético Madrid', 2, 'Madrid', 'Metropolitano Stadium', 1903),
    (10, 'Borussia Dortmund', 3, 'Dortmund', 'Signal Iduna Park', 1909),
    (11, 'Bayer Leverkusen', 3, 'Leverkusen', 'BayArena', 1904),
    (14, 'Marseille', 5, 'Marseille', 'Orange Vélodrome', 1899),
    (15, 'Monaco', 5, 'Monaco', 'Stade Louis II', 1924);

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
    (14, 'Senegal', 'CAF'),
    (15, 'Slovenia', 'UEFA'),
    (16, 'Guinea', 'CAF'),
    (17, 'Finland', 'UEFA'),
    (18, 'Czechia', 'UEFA'),
    (19, 'Serbia', 'UEFA'),
    (20, 'Denmark', 'UEFA'),
    (21, 'Japan', 'AFC'),
    (22, 'Netherlands', 'UEFA'),
    (23, 'Egypt', 'CAF'),
    (24, 'Northern Ireland', 'UEFA'),
    (25, 'Hungary', 'UEFA'),
    (26, 'Colombia', 'CONMEBOL'),
    (27, 'Croatia', 'UEFA'),
    (28, 'Turkey', 'UEFA'),
    (29, 'Poland', 'UEFA'),
    (30, 'Austria', 'UEFA'),
    (31, 'United States', 'CONCACAF'),
    (32, 'Ecuador', 'CONMEBOL'),
    (33, 'Nigeria', 'CAF'),
    (34, 'Algeria', 'CAF'),
    (35, 'Morocco', 'CAF'),
    (36, 'Russia', 'UEFA');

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
    (17, 'Gianluigi', 'Donnarumma', '1999-02-25', 11, 5, 'GK', 1, 'Right', 196, 40000000, ''),
    (18, 'Marquinhos', 'Corrêa', '1994-05-14', 13, 5, 'DEF', 5, 'Right', 183, 50000000, ''),
    (19, 'Vitinha', 'Ferreira', '2000-02-13', 9, 5, 'MID', 17, 'Right', 172, 60000000, ''),
    (20, 'Ousmane', 'Dembélé', '1997-05-15', 2, 5, 'FWD', 10, 'Left', 178, 60000000, ''),
    (21, 'Alisson', 'Becker', '1992-10-02', 13, 6, 'GK', 1, 'Right', 191, 28000000, ''),
    (22, 'Virgil', 'van Dijk', '1991-07-08', 22, 6, 'DEF', 4, 'Right', 193, 25000000, ''),
    (23, 'Alexis', 'Mac Allister', '1998-12-24', 12, 6, 'MID', 10, 'Right', 176, 80000000, ''),
    (24, 'Mohamed', 'Salah', '1992-06-15', 23, 6, 'FWD', 11, 'Left', 175, 55000000, ''),
    (25, 'Ederson', 'Moraes', '1993-08-17', 13, 7, 'GK', 31, 'Left', 188, 25000000, ''),
    (26, 'Rúben', 'Dias', '1997-05-14', 9, 7, 'DEF', 3, 'Right', 187, 80000000, ''),
    (27, 'Rodri', 'Hernández', '1996-06-22', 1, 7, 'MID', 16, 'Right', 191, 110000000, ''),
    (28, 'Erling', 'Haaland', '2000-07-21', 3, 7, 'FWD', 9, 'Left', 195, 180000000, ''),
    (29, 'Marc-André', 'ter Stegen', '1992-04-30', 7, 8, 'GK', 1, 'Right', 187, 28000000, ''),
    (30, 'Ronald', 'Araújo', '1999-03-07', 6, 8, 'DEF', 4, 'Right', 188, 70000000, ''),
    (31, 'Pedri', 'González', '2002-11-25', 1, 8, 'MID', 8, 'Right', 174, 100000000, ''),
    (32, 'Lamine', 'Yamal', '2007-07-13', 1, 8, 'FWD', 19, 'Left', 180, 150000000, ''),
    (33, 'Jan', 'Oblak', '1993-01-07', 15, 9, 'GK', 13, 'Right', 188, 30000000, ''),
    (34, 'José', 'Giménez', '1995-01-20', 6, 9, 'DEF', 2, 'Right', 185, 45000000, ''),
    (35, 'Koke', 'Resurrección', '1992-01-08', 1, 9, 'MID', 6, 'Right', 176, 8000000, ''),
    (36, 'Antoine', 'Griezmann', '1991-03-21', 2, 9, 'FWD', 7, 'Left', 176, 25000000, ''),
    (37, 'Gregor', 'Kobel', '1997-12-06', 10, 10, 'GK', 1, 'Right', 194, 40000000, ''),
    (38, 'Nico', 'Schlotterbeck', '1999-12-01', 7, 10, 'DEF', 4, 'Left', 191, 40000000, ''),
    (39, 'Julian', 'Brandt', '1996-05-02', 7, 10, 'MID', 10, 'Right', 185, 40000000, ''),
    (40, 'Serhou', 'Guirassy', '1996-03-12', 16, 10, 'FWD', 9, 'Right', 187, 40000000, ''),
    (41, 'Lukáš', 'Hrádecký', '1989-11-24', 17, 11, 'GK', 1, 'Right', 192, 4000000, ''),
    (42, 'Jonathan', 'Tah', '1996-02-11', 7, 11, 'DEF', 4, 'Right', 195, 30000000, ''),
    (43, 'Florian', 'Wirtz', '2003-05-03', 7, 11, 'MID', 10, 'Right', 177, 130000000, ''),
    (44, 'Patrik', 'Schick', '1996-01-24', 18, 11, 'FWD', 14, 'Left', 191, 22000000, ''),
    (53, 'Gerónimo', 'Rulli', '1992-05-20', 12, 14, 'GK', 1, 'Right', 189, 5000000, ''),
    (54, 'Leonardo', 'Balerdi', '1999-01-26', 12, 14, 'DEF', 5, 'Right', 187, 20000000, ''),
    (55, 'Pierre-Emile', 'Højbjerg', '1995-08-05', 20, 14, 'MID', 23, 'Right', 185, 18000000, ''),
    (56, 'Mason', 'Greenwood', '2001-10-01', 4, 14, 'FWD', 10, 'Left', 181, 35000000, ''),
    (57, 'Philipp', 'Köhn', '1998-04-02', 10, 15, 'GK', 16, 'Right', 190, 10000000, ''),
    (58, 'Thilo', 'Kehrer', '1996-09-21', 7, 15, 'DEF', 5, 'Right', 186, 12000000, ''),
    (59, 'Denis', 'Zakaria', '1996-11-20', 10, 15, 'MID', 6, 'Right', 191, 25000000, ''),
    (60, 'Takumi', 'Minamino', '1995-01-16', 21, 15, 'FWD', 18, 'Right', 174, 15000000, ''),
    (61, 'Gabriel', 'Magalhães', '1997-12-19', 13, 1, 'DEF', 6, 'Left', 190, 70000000, ''),
    (62, 'Declan', 'Rice', '1999-01-14', 4, 1, 'MID', 41, 'Right', 188, 120000000, ''),
    (63, 'Gabriel', 'Martinelli', '2001-06-18', 13, 1, 'FWD', 11, 'Right', 178, 65000000, ''),
    (64, 'Leandro', 'Trossard', '1994-12-04', 5, 1, 'FWD', 19, 'Right', 172, 30000000, ''),
    (65, 'Jurriën', 'Timber', '2001-06-17', 22, 1, 'DEF', 12, 'Right', 179, 45000000, ''),
    (66, 'Dominik', 'Szoboszlai', '2000-10-25', 25, 6, 'MID', 8, 'Right', 186, 75000000, ''),
    (67, 'Cody', 'Gakpo', '1999-05-07', 22, 6, 'FWD', 18, 'Right', 193, 70000000, ''),
    (68, 'Ryan', 'Gravenberch', '2002-05-16', 22, 6, 'MID', 38, 'Right', 190, 70000000, ''),
    (69, 'Conor', 'Bradley', '2003-07-09', 24, 6, 'DEF', 84, 'Right', 180, 25000000, ''),
    (70, 'Phil', 'Foden', '2000-05-28', 4, 7, 'MID', 47, 'Left', 171, 120000000, ''),
    (71, 'Bernardo', 'Silva', '1994-08-10', 9, 7, 'MID', 20, 'Left', 173, 50000000, ''),
    (72, 'Joško', 'Gvardiol', '2002-01-23', 27, 7, 'DEF', 24, 'Left', 185, 75000000, ''),
    (73, 'Savinho', 'Moreira', '2004-04-10', 13, 7, 'FWD', 26, 'Left', 176, 55000000, ''),
    (74, 'Vinícius', 'Júnior', '2000-07-12', 13, 2, 'FWD', 7, 'Right', 176, 180000000, ''),
    (75, 'Jude', 'Bellingham', '2003-06-29', 4, 2, 'MID', 5, 'Right', 186, 160000000, ''),
    (76, 'Arda', 'Güler', '2005-02-25', 28, 2, 'MID', 15, 'Left', 175, 45000000, ''),
    (77, 'Eduardo', 'Camavinga', '2002-11-10', 2, 2, 'MID', 6, 'Left', 182, 80000000, ''),
    (78, 'Dani', 'Carvajal', '1992-01-11', 1, 2, 'DEF', 2, 'Right', 173, 12000000, ''),
    (79, 'Raphinha', 'Dias', '1996-12-14', 13, 8, 'FWD', 11, 'Left', 176, 80000000, ''),
    (80, 'Pablo', 'Gavi', '2004-08-05', 1, 8, 'MID', 6, 'Right', 173, 90000000, ''),
    (81, 'Fermín', 'López', '2003-05-11', 1, 8, 'MID', 16, 'Right', 176, 50000000, ''),
    (82, 'Robert', 'Lewandowski', '1988-08-21', 29, 8, 'FWD', 9, 'Right', 185, 15000000, ''),
    (83, 'Julián', 'Álvarez', '2000-01-31', 12, 9, 'FWD', 19, 'Right', 170, 90000000, ''),
    (84, 'Marcos', 'Llorente', '1995-02-12', 1, 9, 'MID', 14, 'Right', 184, 30000000, ''),
    (85, 'Álex', 'Baena', '2001-07-20', 1, 9, 'MID', 10, 'Left', 174, 50000000, ''),
    (86, 'Conor', 'Gallagher', '2000-02-06', 4, 9, 'MID', 4, 'Right', 182, 40000000, ''),
    (87, 'Michael', 'Olise', '2001-12-12', 2, 3, 'FWD', 17, 'Left', 184, 65000000, ''),
    (88, 'Leon', 'Goretzka', '1995-02-06', 7, 3, 'MID', 8, 'Right', 189, 22000000, ''),
    (89, 'Aleksandar', 'Pavlović', '2004-05-03', 7, 3, 'MID', 45, 'Right', 188, 50000000, ''),
    (90, 'Alphonso', 'Davies', '2000-11-02', 8, 3, 'DEF', 19, 'Left', 183, 50000000, ''),
    (91, 'Luis', 'Díaz', '1997-01-13', 26, 3, 'FWD', 14, 'Right', 180, 75000000, ''),
    (92, 'Julian', 'Ryerson', '1997-11-17', 3, 10, 'DEF', 26, 'Right', 183, 20000000, ''),
    (93, 'Karim', 'Adeyemi', '2002-01-18', 7, 10, 'FWD', 27, 'Left', 180, 35000000, ''),
    (94, 'Felix', 'Nmecha', '2000-10-10', 7, 10, 'MID', 8, 'Right', 190, 25000000, ''),
    (95, 'Maximilian', 'Beier', '2002-10-17', 7, 10, 'FWD', 14, 'Right', 185, 30000000, ''),
    (96, 'Alejandro', 'Grimaldo', '1995-09-20', 1, 11, 'DEF', 20, 'Left', 171, 35000000, ''),
    (97, 'Granit', 'Xhaka', '1992-09-27', 10, 11, 'MID', 34, 'Left', 186, 15000000, ''),
    (98, 'Exequiel', 'Palacios', '1998-10-05', 12, 11, 'MID', 25, 'Right', 177, 40000000, ''),
    (99, 'Piero', 'Hincapié', '2002-01-09', 32, 11, 'DEF', 3, 'Left', 184, 50000000, ''),
    (100, 'Nuno', 'Mendes', '2002-06-19', 9, 5, 'DEF', 25, 'Left', 180, 65000000, ''),
    (101, 'Achraf', 'Hakimi', '1998-11-04', 35, 5, 'DEF', 2, 'Right', 181, 60000000, ''),
    (102, 'Warren', 'Zaïre-Emery', '2006-03-08', 2, 5, 'MID', 33, 'Right', 178, 60000000, ''),
    (103, 'Bradley', 'Barcola', '2002-09-02', 2, 5, 'FWD', 29, 'Right', 182, 65000000, ''),
    (104, 'Désiré', 'Doué', '2005-06-03', 2, 5, 'FWD', 14, 'Right', 181, 50000000, ''),
    (105, 'Amine', 'Gouiri', '2000-02-16', 34, 14, 'FWD', 9, 'Right', 181, 25000000, ''),
    (106, 'Valentin', 'Rongier', '1994-12-07', 2, 14, 'MID', 21, 'Right', 172, 8000000, ''),
    (107, 'Amine', 'Harit', '1997-06-18', 35, 14, 'MID', 11, 'Right', 180, 10000000, ''),
    (108, 'Quentin', 'Merlin', '2002-05-22', 2, 14, 'DEF', 3, 'Left', 173, 12000000, ''),
    (109, 'Aleksandr', 'Golovin', '1996-05-30', 36, 15, 'MID', 10, 'Right', 178, 25000000, ''),
    (110, 'Lamine', 'Camara', '2004-01-22', 14, 15, 'MID', 15, 'Right', 173, 20000000, ''),
    (111, 'Maghnes', 'Akliouche', '2002-02-25', 2, 15, 'MID', 11, 'Left', 183, 40000000, ''),
    (112, 'Folarin', 'Balogun', '2001-07-03', 31, 15, 'FWD', 9, 'Left', 178, 30000000, '');

UPDATE players
SET image_path = CASE player_id
    WHEN 1 THEN '/icons/images/david raya.webp'
    WHEN 2 THEN '/icons/images/saliba.webp'
    WHEN 3 THEN '/icons/images/martin odegaard.webp'
    WHEN 4 THEN '/icons/images/bukayo saka.webp'
    WHEN 6 THEN '/icons/images/antonio rudiger.webp'
    WHEN 7 THEN '/icons/images/valverde.webp'
    WHEN 8 THEN '/icons/images/mbappe.webp'
    WHEN 9 THEN '/icons/images/neuer.webp'
    WHEN 10 THEN '/icons/images/upamecano.webp'
    WHEN 11 THEN '/icons/images/musiala.webp'
    WHEN 12 THEN '/icons/images/harry kane.webp'
    WHEN 5 THEN '/icons/images/thibaut cortouis.jpg'
    WHEN 17 THEN '/icons/images/donnarumma.webp'
    WHEN 18 THEN '/icons/images/marquinhos.jpg'
    WHEN 19 THEN '/icons/images/vitinha.webp'
    WHEN 20 THEN '/icons/images/ousmane dembele.webp'
    WHEN 21 THEN '/icons/images/becker.jpg'
    WHEN 22 THEN '/icons/images/virgin van djik.webp'
    WHEN 23 THEN '/icons/images/alexis mac allister.webp'
    WHEN 24 THEN '/icons/images/mohamed salah.webp'
    WHEN 25 THEN '/icons/images/ederson moraes.webp'
    WHEN 26 THEN '/icons/images/ruben dias.webp'
    WHEN 27 THEN '/icons/images/rodri.webp'
    WHEN 28 THEN '/icons/images/haaland.webp'
    WHEN 30 THEN '/icons/images/araujo.jpg'
    WHEN 31 THEN '/icons/images/pedri.webp'
    WHEN 29 THEN '/icons/images/marc andre ter stegen.webp'
    WHEN 32 THEN '/icons/images/lamine yamal.webp'
    WHEN 33 THEN '/icons/images/jan oblak.webp'
    WHEN 34 THEN '/icons/images/jose gimenez.webp'
    WHEN 35 THEN '/icons/images/koke.jpg'
    WHEN 36 THEN '/icons/images/greizmann.jpg'
    WHEN 37 THEN '/icons/images/gregor kobel.webp'
    WHEN 38 THEN '/icons/images/nico schlotterbeck.webp'
    WHEN 39 THEN '/icons/images/julian brandt.jpg'
    WHEN 40 THEN '/icons/images/guirassy.webp'
    WHEN 41 THEN '/icons/images/lukas hradecky.webp'
    WHEN 42 THEN '/icons/images/jonathan tah.webp'
    WHEN 43 THEN '/icons/images/wirtz.webp'
    WHEN 44 THEN '/icons/images/patrick schick.webp'
    WHEN 53 THEN '/icons/images/geronimo rulli.webp'
    WHEN 54 THEN '/icons/images/balerdi.jpg'
    WHEN 56 THEN '/icons/images/mason greenwood.webp'
    WHEN 55 THEN '/icons/images/pierre emile hojburj.webp'
    WHEN 57 THEN '/icons/images/phillipp kohnn.jpg'
    WHEN 58 THEN '/icons/images/kehrer.webp'
    WHEN 59 THEN '/icons/images/denis zakaria.webp'
    WHEN 60 THEN '/icons/images/takumi minamino.webp'
    WHEN 61 THEN '/icons/images/gabriel maghaeles.webp'
    WHEN 62 THEN '/icons/images/declan rice.webp'
    WHEN 63 THEN '/icons/images/martinelli.webp'
    WHEN 64 THEN '/icons/images/leonard trossard.jpg'
    WHEN 65 THEN '/icons/images/jurrien timber.webp'
    WHEN 69 THEN '/icons/images/conor bradley.jpg'
    WHEN 67 THEN '/icons/images/cody gakpo.webp'
    WHEN 68 THEN '/icons/images/gravenberch.webp'
    WHEN 66 THEN '/icons/images/szoboslai.webp'
    WHEN 75 THEN '/icons/images/bellingham.jpg'
    WHEN 70 THEN '/icons/images/phil foden.webp'
    WHEN 71 THEN '/icons/images/bernardo silva.webp'
    WHEN 72 THEN '/icons/images/gvardiol.webp'
    WHEN 73 THEN '/icons/images/savinho moreira.webp'
    WHEN 74 THEN '/icons/images/vini jr.webp'
    WHEN 76 THEN '/icons/images/arda guler.jpg'
    WHEN 77 THEN '/icons/images/camavinga.jpg'
    WHEN 78 THEN '/icons/images/carvajal.webp'
    WHEN 79 THEN '/icons/images/raphinha dias belloli.webp'
    WHEN 80 THEN '/icons/images/gavi.webp'
    WHEN 81 THEN '/icons/images/fermin lopez.webp'
    WHEN 82 THEN '/icons/images/lewandowski.webp'
    WHEN 83 THEN '/icons/images/julian alvarez.webp'
    WHEN 84 THEN '/icons/images/marcos llorente.jpg'
    WHEN 86 THEN '/icons/images/gallagher.webp'
    WHEN 87 THEN '/icons/images/olise.webp'
    WHEN 88 THEN '/icons/images/leon goretzka.webp'
    WHEN 89 THEN '/icons/images/aleksander pavlovic.jpg'
    WHEN 90 THEN '/icons/images/alphonso davies.webp'
    WHEN 91 THEN '/icons/images/luis diaz.webp'
    WHEN 92 THEN '/icons/images/julian ryerson.webp'
    WHEN 94 THEN '/icons/images/felix nmecha.webp'
    WHEN 85 THEN '/icons/images/alex baena.jpg'
    WHEN 93 THEN '/icons/images/karim adeyemi.jpg'
    WHEN 95 THEN '/icons/images/beier.jpg'
    WHEN 96 THEN '/icons/images/alejandro grimaldo.jpg'
    WHEN 97 THEN '/icons/images/granit xhaka.webp'
    WHEN 98 THEN '/icons/images/exequiel palacios.webp'
    WHEN 99 THEN '/icons/images/piero hincapie.webp'
    WHEN 103 THEN '/icons/images/barcola.jpg'
    WHEN 104 THEN '/icons/images/doue.webp'
    WHEN 105 THEN '/icons/images/amine gouiri.webp'
    WHEN 106 THEN '/icons/images/valentin rongier.webp'
    WHEN 107 THEN '/icons/images/amine harit.webp'
    WHEN 101 THEN '/icons/images/hakimi.webp'
    WHEN 108 THEN '/icons/images/quentin merlin.webp'
    WHEN 100 THEN '/icons/images/nuno mendes.webp'
    WHEN 102 THEN '/icons/images/warren zaire emery.webp'
    WHEN 109 THEN '/icons/images/aleksander golovin.jpg'
    WHEN 110 THEN '/icons/images/lamine camara.webp'
    WHEN 111 THEN '/icons/images/maghnes ackilouche.jpg'
    WHEN 112 THEN '/icons/images/folarin balogun.jpg'
END
WHERE player_id IN (
    1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 17, 18, 19, 20, 21, 22, 23,
    24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40,
    41, 42, 43, 44, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65,
    66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82,
    83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99,
    100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112
);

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
    (17, 17, '2025/26', 17, 1530, 0, 0, 1, 0),
    (18, 18, '2025/26', 20, 1800, 1, 0, 2, 0),
    (19, 19, '2025/26', 19, 1600, 3, 7, 2, 0),
    (20, 20, '2025/26', 18, 1400, 6, 5, 1, 0),
    (21, 21, '2025/26', 20, 1800, 0, 0, 1, 0),
    (22, 22, '2025/26', 19, 1710, 1, 1, 2, 0),
    (23, 23, '2025/26', 18, 1450, 4, 5, 3, 0),
    (24, 24, '2025/26', 20, 1700, 12, 4, 1, 0),
    (25, 25, '2025/26', 18, 1620, 0, 0, 0, 0),
    (26, 26, '2025/26', 19, 1710, 2, 0, 4, 0),
    (27, 27, '2025/26', 10, 850, 1, 2, 2, 0),
    (28, 28, '2025/26', 20, 1750, 16, 3, 2, 0),
    (29, 29, '2025/26', 17, 1530, 0, 0, 0, 0),
    (30, 30, '2025/26', 16, 1400, 1, 0, 5, 1),
    (31, 31, '2025/26', 18, 1450, 3, 4, 2, 0),
    (32, 32, '2025/26', 20, 1600, 7, 8, 1, 0),
    (33, 33, '2025/26', 20, 1800, 0, 0, 1, 0),
    (34, 34, '2025/26', 18, 1600, 1, 0, 6, 0),
    (35, 35, '2025/26', 15, 1100, 1, 2, 4, 0),
    (36, 36, '2025/26', 20, 1500, 6, 4, 1, 0),
    (37, 37, '2025/26', 18, 1620, 0, 0, 0, 0),
    (38, 38, '2025/26', 18, 1600, 2, 1, 4, 0),
    (39, 39, '2025/26', 17, 1300, 4, 5, 2, 0),
    (40, 40, '2025/26', 20, 1600, 10, 2, 2, 0),
    (41, 41, '2025/26', 17, 1530, 0, 0, 1, 0),
    (42, 42, '2025/26', 20, 1800, 2, 0, 3, 0),
    (43, 43, '2025/26', 19, 1550, 8, 6, 1, 0),
    (44, 44, '2025/26', 15, 900, 7, 1, 2, 0),
    (53, 53, '2025/26', 16, 1440, 0, 0, 1, 0),
    (54, 54, '2025/26', 20, 1800, 1, 0, 4, 0),
    (55, 55, '2025/26', 19, 1550, 2, 3, 5, 0),
    (56, 56, '2025/26', 18, 1450, 9, 3, 2, 0),
    (57, 57, '2025/26', 14, 1260, 0, 0, 0, 0),
    (58, 58, '2025/26', 19, 1650, 1, 1, 3, 0),
    (59, 59, '2025/26', 17, 1400, 2, 2, 4, 0),
    (60, 60, '2025/26', 20, 1450, 5, 4, 1, 0),
    (61, 61, '2025/26', 20, 1800, 2, 1, 4, 0),
    (62, 62, '2025/26', 19, 1700, 4, 5, 3, 0),
    (63, 63, '2025/26', 18, 1400, 7, 3, 2, 0),
    (64, 64, '2025/26', 17, 1000, 5, 2, 1, 0),
    (65, 65, '2025/26', 16, 1300, 1, 2, 3, 0),
    (66, 66, '2025/26', 20, 1650, 5, 4, 4, 0),
    (67, 67, '2025/26', 19, 1500, 8, 3, 1, 0),
    (68, 68, '2025/26', 18, 1400, 2, 3, 3, 0),
    (69, 69, '2025/26', 15, 1100, 0, 2, 2, 0),
    (70, 70, '2025/26', 20, 1550, 7, 5, 1, 0),
    (71, 71, '2025/26', 19, 1450, 4, 5, 2, 0),
    (72, 72, '2025/26', 18, 1550, 2, 1, 4, 0),
    (73, 73, '2025/26', 17, 1200, 5, 4, 2, 0),
    (74, 74, '2025/26', 19, 1600, 12, 6, 2, 0),
    (75, 75, '2025/26', 18, 1500, 6, 4, 3, 0),
    (76, 76, '2025/26', 17, 1000, 4, 3, 1, 0),
    (77, 77, '2025/26', 18, 1300, 2, 2, 4, 0),
    (78, 78, '2025/26', 14, 1000, 0, 1, 2, 0),
    (79, 79, '2025/26', 20, 1650, 9, 7, 2, 0),
    (80, 80, '2025/26', 16, 1200, 2, 3, 5, 0),
    (81, 81, '2025/26', 18, 1300, 5, 3, 2, 0),
    (82, 82, '2025/26', 19, 1500, 13, 2, 1, 0),
    (83, 83, '2025/26', 20, 1600, 11, 4, 2, 0),
    (84, 84, '2025/26', 18, 1450, 3, 4, 5, 0),
    (85, 85, '2025/26', 17, 1250, 4, 5, 2, 0),
    (86, 86, '2025/26', 19, 1500, 2, 3, 4, 0),
    (87, 87, '2025/26', 18, 1400, 6, 7, 1, 0),
    (88, 88, '2025/26', 16, 1100, 3, 2, 3, 0),
    (89, 89, '2025/26', 19, 1400, 2, 3, 3, 0),
    (90, 90, '2025/26', 17, 1300, 1, 4, 2, 0),
    (91, 91, '2025/26', 20, 1550, 10, 5, 1, 0),
    (92, 92, '2025/26', 19, 1600, 1, 3, 4, 0),
    (93, 93, '2025/26', 18, 1300, 7, 3, 2, 0),
    (94, 94, '2025/26', 17, 1200, 2, 2, 3, 0),
    (95, 95, '2025/26', 16, 1100, 6, 2, 1, 0),
    (96, 96, '2025/26', 20, 1750, 4, 7, 2, 0),
    (97, 97, '2025/26', 18, 1550, 2, 4, 5, 0),
    (98, 98, '2025/26', 17, 1400, 3, 3, 3, 0),
    (99, 99, '2025/26', 16, 1250, 1, 1, 4, 0),
    (100, 100, '2025/26', 19, 1600, 2, 6, 3, 0),
    (101, 101, '2025/26', 20, 1750, 3, 5, 2, 0),
    (102, 102, '2025/26', 17, 1250, 2, 3, 2, 0),
    (103, 103, '2025/26', 19, 1400, 8, 5, 1, 0),
    (104, 104, '2025/26', 16, 1000, 5, 3, 2, 0),
    (105, 105, '2025/26', 18, 1350, 7, 3, 1, 0),
    (106, 106, '2025/26', 16, 1100, 1, 3, 4, 0),
    (107, 107, '2025/26', 17, 1200, 3, 4, 2, 0),
    (108, 108, '2025/26', 18, 1400, 1, 4, 3, 0),
    (109, 109, '2025/26', 19, 1500, 5, 6, 2, 0),
    (110, 110, '2025/26', 18, 1300, 3, 4, 4, 0),
    (111, 111, '2025/26', 17, 1200, 5, 5, 2, 0),
    (112, 112, '2025/26', 16, 1100, 6, 2, 1, 0);

INSERT OR IGNORE INTO season_stats (
    stat_id, player_id, season, appearances, minutes, goals, assists, yellow_cards, red_cards
)
SELECT
    1000 + p.player_id,
    p.player_id,
    '2024/25',
    12 + (p.player_id * 7 % 23),
    (12 + (p.player_id * 7 % 23)) * (62 + (p.player_id % 29)),
    CASE p.position
        WHEN 'GK' THEN 0
        WHEN 'DEF' THEN p.player_id % 5
        WHEN 'MID' THEN p.player_id % 11
        ELSE p.player_id % 19
    END,
    CASE p.position
        WHEN 'GK' THEN 0
        WHEN 'DEF' THEN p.player_id % 4
        WHEN 'MID' THEN p.player_id % 8
        ELSE p.player_id % 7
    END,
    p.player_id % 6,
    CASE WHEN p.player_id % 31 = 0 THEN 1 ELSE 0 END
FROM players p;

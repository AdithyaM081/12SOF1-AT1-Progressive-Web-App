const fs = require('fs');
const path = require('path');
const Database = require('better-sqlite3');

const dataDirectory = path.join(__dirname, '..', 'data');
fs.mkdirSync(dataDirectory, { recursive: true });

const database = new Database(path.join(dataDirectory, 'footydex.sqlite'));
database.pragma('foreign_keys = ON');
database.pragma('journal_mode = WAL');
database.function('unicode_lower', (value) => String(value).toLowerCase());
database.exec(fs.readFileSync(path.join(__dirname, 'schema.sql'), 'utf8'));
database.exec(`
    DELETE FROM players
    WHERE club_id IN (
        SELECT c.club_id
        FROM clubs c
        JOIN leagues l ON l.league_id = c.league_id
        WHERE l.name = 'Serie A'
    );
    DELETE FROM clubs
    WHERE league_id IN (SELECT league_id FROM leagues WHERE name = 'Serie A');
    DELETE FROM leagues WHERE name = 'Serie A';
`);
database.exec(fs.readFileSync(path.join(__dirname, 'seed.sql'), 'utf8'));

module.exports = database;

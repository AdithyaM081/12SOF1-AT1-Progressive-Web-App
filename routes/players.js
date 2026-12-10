const express = require('express');
const database = require('../db/database');

const router = express.Router();
const positions = new Set(['GK', 'DEF', 'MID', 'FWD']);
const playerSortColumns = {
    name: 'p.last_name COLLATE NOCASE',
    age: 'age',
    market_value_eur: 'p.market_value_eur',
    goals: 'COALESCE(ss.goals, 0)',
    assists: 'COALESCE(ss.assists, 0)',
    appearances: 'COALESCE(ss.appearances, 0)',
    minutes: 'COALESCE(ss.minutes, 0)'
};
const leaderboardMetrics = {
    goals: 'COALESCE(ss.goals, 0)',
    assists: 'COALESCE(ss.assists, 0)',
    appearances: 'COALESCE(ss.appearances, 0)',
    minutes: 'COALESCE(ss.minutes, 0)',
    market_value_eur: 'p.market_value_eur'
};

function getSeason(requestedSeason) {
    if (requestedSeason !== undefined) {
        if (typeof requestedSeason !== 'string' || !/^\d{4}\/\d{2}$/.test(requestedSeason)) {
            return null;
        }
        const available = database.prepare(
            'SELECT 1 FROM season_stats WHERE season = ? LIMIT 1'
        ).get(requestedSeason);
        return available ? requestedSeason : null;
    }

    const row = database.prepare(
        'SELECT season FROM season_stats ORDER BY season DESC LIMIT 1'
    ).get();
    return row ? row.season : null;
}

function getLimit(value, fallback, maximum) {
    if (value === undefined) {
        return fallback;
    }
    if (typeof value !== 'string' || !/^\d+$/.test(value)) {
        return null;
    }

    const limit = Number(value);
    return Number.isSafeInteger(limit) && limit >= 1 && limit <= maximum ? limit : null;
}

function getOffset(value) {
    if (value === undefined) {
        return 0;
    }
    if (typeof value !== 'string' || !/^\d+$/.test(value)) {
        return null;
    }

    const offset = Number(value);
    return Number.isSafeInteger(offset) ? offset : null;
}

function getOptionalText(value, maximumLength) {
    if (value === undefined) {
        return '';
    }
    if (typeof value !== 'string' || value.trim().length > maximumLength) {
        return null;
    }
    return value.trim();
}

function playerFilters(query) {
    const conditions = [];
    const parameters = [];

    const search = getOptionalText(query.search, 80);
    const nation = getOptionalText(query.nation, 40);
    const club = getOptionalText(query.club, 50);
    const league = getOptionalText(query.league, 50);
    const position = getOptionalText(query.position, 3);

    if ([search, nation, club, league, position].includes(null)) {
        return null;
    }
    if (position && !positions.has(position.toUpperCase())) {
        return null;
    }

    if (search) {
        conditions.push(
            "(instr(unicode_lower(p.first_name || ' ' || p.last_name), unicode_lower(?)) > 0 " +
            "OR instr(unicode_lower(p.last_name || ' ' || p.first_name), unicode_lower(?)) > 0)"
        );
        parameters.push(search, search);
    }
    if (nation) {
        conditions.push('n.name = ? COLLATE NOCASE');
        parameters.push(nation);
    }
    if (club) {
        conditions.push('c.name = ? COLLATE NOCASE');
        parameters.push(club);
    }
    if (league) {
        conditions.push('l.name = ? COLLATE NOCASE');
        parameters.push(league);
    }
    if (position) {
        conditions.push('p.position = ?');
        parameters.push(position.toUpperCase());
    }

    return {
        where: conditions.length ? `WHERE ${conditions.join(' AND ')}` : '',
        parameters
    };
}

const playerJoins = `
    FROM players p
    JOIN nations n ON n.nation_id = p.nation_id
    JOIN clubs c ON c.club_id = p.club_id
    JOIN leagues l ON l.league_id = c.league_id
`;

const playerFields = `
    p.player_id,
    p.first_name,
    p.last_name,
    p.date_of_birth,
    CAST(strftime('%Y', 'now') AS INTEGER)
        - CAST(strftime('%Y', p.date_of_birth) AS INTEGER)
        - (strftime('%m-%d', 'now') < strftime('%m-%d', p.date_of_birth)) AS age,
    p.position,
    p.shirt_number,
    p.preferred_foot,
    p.height_cm,
    p.market_value_eur,
    p.image_path,
    n.name AS nation,
    c.name AS club,
    l.name AS league,
    ss.season,
    ss.appearances,
    ss.minutes,
    ss.goals,
    ss.assists,
    ss.yellow_cards,
    ss.red_cards
`;

router.get('/filters', (request, response) => {
    const leagues = database.prepare(
        'SELECT name FROM leagues ORDER BY name COLLATE NOCASE'
    ).all().map((row) => row.name);
    const clubs = database.prepare(
        'SELECT name FROM clubs ORDER BY name COLLATE NOCASE'
    ).all().map((row) => row.name);
    const nations = database.prepare(
        'SELECT name FROM nations ORDER BY name COLLATE NOCASE'
    ).all().map((row) => row.name);

    return response.json({
        positions: Array.from(positions),
        leagues,
        clubs,
        nations
    });
});

router.get('/seasons', (request, response) => {
    const seasons = database.prepare(
        'SELECT DISTINCT season FROM season_stats ORDER BY season DESC'
    ).all().map((row) => row.season);

    return response.json({ data: seasons });
});

router.get('/players', (request, response) => {
    const filters = playerFilters(request.query);
    const limit = getLimit(request.query.limit, 24, 100);
    const offset = getOffset(request.query.offset);
    const season = getSeason(request.query.season);
    const sort = request.query.sort === undefined ? 'name' : request.query.sort;
    const order = request.query.order === undefined ? 'asc' : request.query.order;

    if (!filters || limit === null || offset === null || !season ||
        typeof sort !== 'string' || !Object.hasOwn(playerSortColumns, sort) ||
        typeof order !== 'string' || !['asc', 'desc'].includes(order.toLowerCase())) {
        return response.status(400).json({ error: 'Invalid player query parameters.' });
    }

    const count = database.prepare(`
        SELECT COUNT(*) AS total
        ${playerJoins}
        ${filters.where}
    `).get(...filters.parameters).total;

    const players = database.prepare(`
        SELECT ${playerFields}
        ${playerJoins}
        LEFT JOIN season_stats ss
            ON ss.player_id = p.player_id AND ss.season = ?
        ${filters.where}
        ORDER BY ${playerSortColumns[sort]} ${order.toUpperCase()},
            ${sort === 'name' ? `p.first_name COLLATE NOCASE ${order.toUpperCase()},` : ''}
            p.player_id ASC
        LIMIT ? OFFSET ?
    `).all(season, ...filters.parameters, limit, offset);

    return response.json({
        data: players,
        pagination: { limit, offset, total: count },
        season
    });
});

router.get('/leaderboards', (request, response) => {
    const metric = request.query.metric === undefined ? 'goals' : request.query.metric;
    const limit = getLimit(request.query.limit, 10, 50);
    const season = getSeason(request.query.season);

    if (typeof metric !== 'string' || !Object.hasOwn(leaderboardMetrics, metric) ||
        limit === null || !season) {
        return response.status(400).json({ error: 'Invalid leaderboard query parameters.' });
    }

    const data = database.prepare(`
        SELECT ${playerFields}, ${leaderboardMetrics[metric]} AS value
        ${playerJoins}
        LEFT JOIN season_stats ss
            ON ss.player_id = p.player_id AND ss.season = ?
        ORDER BY value DESC, p.last_name COLLATE NOCASE, p.first_name COLLATE NOCASE
        LIMIT ?
    `).all(season, limit);

    return response.json({ metric, season, data });
});

router.get('/players/:id', (request, response) => {
    if (!/^\d+$/.test(request.params.id)) {
        return response.status(400).json({ error: 'Player ID must be a positive integer.' });
    }

    const playerId = Number(request.params.id);
    const season = getSeason(request.query.season);
    if (!Number.isSafeInteger(playerId) || playerId < 1 || !season) {
        return response.status(400).json({ error: 'Invalid player query parameters.' });
    }

    const player = database.prepare(`
        SELECT ${playerFields}
        ${playerJoins}
        LEFT JOIN season_stats ss
            ON ss.player_id = p.player_id AND ss.season = ?
        WHERE p.player_id = ?
    `).get(season, playerId);

    if (!player) {
        return response.status(404).json({ error: 'Player not found.' });
    }

    return response.json({ data: player, season });
});

module.exports = router;

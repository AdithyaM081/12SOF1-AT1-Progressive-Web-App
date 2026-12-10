# FootyDex

FootyDex is a progressive web app for browsing professional football players, viewing profiles, and comparing season statistics.

## Run locally

Requirements: Node.js 18 or newer.

```sh
npm install
npm start
```

Open [http://localhost:3000](http://localhost:3000). Express serves the website and API. On first startup, FootyDex creates `data/footydex.sqlite`, applies the schema, and loads the sample data.

## Features

- Search players by name, including UTF-8 names with accents.
- Filter by position, nation, club, and league; sort and paginate results.
- Switch between light and dark themes; the preference is saved on the device.
- Select the 2024/25 or 2025/26 sample season for catalogue stats, profiles, and leaderboards.
- View player profiles and season statistics.
- View player photos where available, with initials shown when no photo is supplied.
- Compare goals, assists, appearances, minutes, and market values on leaderboards.
- Install the PWA and revisit cached pages and successful API responses offline.

The service worker caches the app shell and successful GET responses. New searches or API queries that have not been cached still need a network connection. PWA installation is available on `localhost` during development and requires HTTPS when hosted.

## API

- `GET /api/players` — list players; supports `search`, `position`, `nation`, `club`, `league`, `sort`, `order`, `limit`, `offset`, and `season`.
- `GET /api/players/:id` — player details and selected-season statistics.
- `GET /api/filters` — available positions, nations, clubs, and leagues.
- `GET /api/seasons` — available seasons in the database.
- `GET /api/leaderboards?metric=goals` — top players for a supported metric.
- `GET /api/health` — server health check.

For example: `/api/players?position=MID&nation=Spain&sort=assists&order=desc`.

## Database design

The SQLite schema is in `db/schema.sql`; the sample data is in `db/seed.sql`.

The five tables are `leagues`, `clubs`, `nations`, `players`, and `season_stats`. Foreign keys connect clubs to leagues, players to clubs and nations, and season statistics to players. `CHECK` constraints enforce text lengths and valid ranges because SQLite does not enforce declared `VARCHAR` lengths. The schema also adds indexes for common filters.

Date of birth is stored instead of age, and the API calculates age when it queries a player. This avoids storing a value that becomes stale every birthday.

The seed contains 100 players: 25 each across the Premier League, La Liga, Bundesliga, and Ligue 1. Statistics for both seasons are generated demo figures so the season selector has different values to show; they are not real or live data. Market values are sample data too.

## Project layout

```text
db/
  database.js
  schema.sql
  seed.sql
routes/
  players.js
public/
  index.html
  player.html
  leaderboard.html
  css/style.css
  js/
    app.js
    player.js
    leaderboard.js
    site.js
  icons/images/
  manifest.json
  sw.js
server.js
```

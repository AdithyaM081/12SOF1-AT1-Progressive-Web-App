const limit = 12;
let offset = 0;
let total = 0;
let requestController;
let searchTimer;

const controls = {
    search: document.querySelector('#search'),
    position: document.querySelector('#position-filter'),
    nation: document.querySelector('#nation-filter'),
    club: document.querySelector('#club-filter'),
    league: document.querySelector('#league-filter'),
    sort: document.querySelector('#sort'),
    order: document.querySelector('#order')
};

const playerGrid = document.querySelector('#player-grid');
const statusMessage = document.querySelector('#app-status');
const resultCount = document.querySelector('#result-count');
const previousButton = document.querySelector('#previous-page');
const nextButton = document.querySelector('#next-page');
const pageStatus = document.querySelector('#page-status');

function updateNetworkStatus() {
    const status = document.querySelector('#network-status');
    status.textContent = navigator.onLine ? 'Online' : 'Offline';
    status.classList.toggle('is-offline', !navigator.onLine);
}

function addOptions(select, values) {
    for (const value of values) {
        const option = document.createElement('option');
        option.value = value;
        option.textContent = value;
        select.append(option);
    }
}

function initials(player) {
    return `${player.first_name.charAt(0)}${player.last_name.charAt(0)}`.toUpperCase();
}

function formatValue(value) {
    if (value === null || value === undefined) {
        return '—';
    }
    return new Intl.NumberFormat('en-GB', {
        style: 'currency',
        currency: 'EUR',
        maximumFractionDigits: 0,
        notation: value >= 10000000 ? 'compact' : 'standard'
    }).format(value);
}

function createStat(label, value) {
    const item = document.createElement('div');
    const term = document.createElement('dt');
    const description = document.createElement('dd');
    term.textContent = label;
    description.textContent = value;
    item.append(term, description);
    return item;
}

function createPlayerCard(player) {
    const card = document.createElement('a');
    card.className = 'player-card';
    const profileUrl = new URL('/player.html', window.location.origin);
    profileUrl.searchParams.set('id', player.player_id);
    profileUrl.searchParams.set('season', document.querySelector('#season-select').value);
    card.href = `${profileUrl.pathname}${profileUrl.search}`;

    const header = document.createElement('div');
    header.className = 'player-card-header';
    const avatar = document.createElement('div');
    avatar.className = 'player-avatar';
    avatar.setAttribute('aria-hidden', 'true');
    const fallback = document.createElement('span');
    fallback.textContent = initials(player);
    avatar.append(fallback);
    if (player.image_path) {
        const image = document.createElement('img');
        image.src = encodeURI(player.image_path);
        image.alt = '';
        image.loading = 'lazy';
        image.decoding = 'async';
        image.addEventListener('error', () => image.remove(), { once: true });
        avatar.prepend(image);
    }

    const heading = document.createElement('div');
    heading.className = 'player-heading';
    const position = document.createElement('span');
    position.className = 'player-position';
    position.textContent = player.position;
    const name = document.createElement('h3');
    name.textContent = `${player.first_name} ${player.last_name}`;
    heading.append(position, name);
    header.append(avatar, heading);

    const club = document.createElement('p');
    club.className = 'player-club';
    club.textContent = `${player.club} · ${player.league} · ${player.nation}`;

    const stats = document.createElement('dl');
    stats.className = 'player-stats';
    stats.append(
        createStat('Age', player.age),
        createStat('Goals', player.goals ?? 0),
        createStat('Assists', player.assists ?? 0),
        createStat('Apps', player.appearances ?? 0),
        createStat('Shirt', `#${player.shirt_number}`),
        createStat('Value', formatValue(player.market_value_eur))
    );

    card.append(header, club, stats);
    return card;
}

async function loadFilters() {
    const response = await fetch('/api/filters');
    if (!response.ok) {
        throw new Error('Could not load player filters.');
    }

    const filters = await response.json();
    addOptions(controls.position, filters.positions);
    addOptions(controls.nation, filters.nations);
    addOptions(controls.club, filters.clubs);
    addOptions(controls.league, filters.leagues);
}

async function loadPlayers() {
    if (requestController) {
        requestController.abort();
    }
    requestController = new AbortController();

    const parameters = new URLSearchParams({
        limit: String(limit),
        offset: String(offset),
        sort: controls.sort.value,
        order: controls.order.value,
        season: document.querySelector('#season-select').value
    });
    for (const [key, control] of Object.entries(controls)) {
        if (key !== 'sort' && key !== 'order' && control.value.trim()) {
            parameters.set(key, control.value.trim());
        }
    }

    statusMessage.textContent = 'Loading players...';
    try {
        const response = await fetch(`/api/players?${parameters}`, {
            signal: requestController.signal
        });
        if (!response.ok) {
            throw new Error('The player list could not be loaded.');
        }

        const result = await response.json();
        if (!Array.isArray(result.data)) {
            throw new Error('The server returned an invalid player list.');
        }

        total = result.pagination.total;
        playerGrid.replaceChildren(...result.data.map(createPlayerCard));
        resultCount.textContent = `${total} ${total === 1 ? 'player' : 'players'} · ${result.season}`;
        statusMessage.textContent = result.data.length ? '' : 'No players match those filters.';
        const page = Math.floor(offset / limit) + 1;
        const pages = Math.max(1, Math.ceil(total / limit));
        pageStatus.textContent = `Page ${page} of ${pages}`;
        previousButton.disabled = offset === 0;
        nextButton.disabled = offset + limit >= total;
    } catch (error) {
        if (error.name === 'AbortError') {
            return;
        }
        playerGrid.replaceChildren();
        resultCount.textContent = '';
        pageStatus.textContent = '';
        previousButton.disabled = true;
        nextButton.disabled = true;
        statusMessage.textContent = error.message;
    }
}

function refreshFromFirstPage() {
    offset = 0;
    loadPlayers();
}

for (const control of Object.values(controls)) {
    control.addEventListener('change', refreshFromFirstPage);
}

window.addEventListener('footydex:seasonchange', refreshFromFirstPage);
controls.search.addEventListener('input', () => {
    window.clearTimeout(searchTimer);
    searchTimer = window.setTimeout(refreshFromFirstPage, 250);
});

previousButton.addEventListener('click', () => {
    offset = Math.max(0, offset - limit);
    loadPlayers();
});

nextButton.addEventListener('click', () => {
    if (offset + limit < total) {
        offset += limit;
        loadPlayers();
    }
});

window.addEventListener('online', updateNetworkStatus);
window.addEventListener('offline', updateNetworkStatus);
updateNetworkStatus();

Promise.all([loadFilters(), window.footyDexSeasonReady])
    .then(loadPlayers)
    .catch((error) => {
        statusMessage.textContent = error.message;
    });

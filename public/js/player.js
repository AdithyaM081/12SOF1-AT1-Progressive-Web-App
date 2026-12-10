function updateNetworkStatus() {
    const status = document.querySelector('#network-status');
    status.textContent = navigator.onLine ? 'Online' : 'Offline';
    status.classList.toggle('is-offline', !navigator.onLine);
}

function createDetail(label, value) {
    const item = document.createElement('div');
    const term = document.createElement('dt');
    const description = document.createElement('dd');
    term.textContent = label;
    description.textContent = value;
    item.append(term, description);
    return item;
}

function formatCurrency(value) {
    return new Intl.NumberFormat('en-GB', {
        style: 'currency',
        currency: 'EUR',
        maximumFractionDigits: 0,
        notation: value >= 10000000 ? 'compact' : 'standard'
    }).format(value);
}

function renderPlayer(player, season) {
    const profile = document.querySelector('#profile');
    const status = document.querySelector('#profile-status');
    const hero = document.createElement('div');
    hero.className = 'profile-hero';

    const avatar = document.createElement('div');
    avatar.className = 'profile-avatar';
    avatar.setAttribute('aria-hidden', 'true');
    const fallback = document.createElement('span');
    fallback.textContent = `${player.first_name.charAt(0)}${player.last_name.charAt(0)}`.toUpperCase();
    avatar.append(fallback);
    if (player.image_path) {
        const image = document.createElement('img');
        image.src = encodeURI(player.image_path);
        image.alt = '';
        image.decoding = 'async';
        image.addEventListener('error', () => image.remove(), { once: true });
        avatar.prepend(image);
    }

    const identity = document.createElement('div');
    const position = document.createElement('p');
    position.className = 'eyebrow';
    position.textContent = `${player.position} · #${player.shirt_number}`;
    const name = document.createElement('h1');
    name.textContent = `${player.first_name} ${player.last_name}`;
    const club = document.createElement('p');
    club.textContent = `${player.club} · ${player.league} · ${player.nation}`;
    identity.append(position, name, club);
    hero.append(avatar, identity);

    const details = document.createElement('dl');
    details.className = 'profile-details';
    details.append(
        createDetail('Age', `${player.age} years`),
        createDetail('Date of birth', player.date_of_birth),
        createDetail('Height', `${player.height_cm} cm`),
        createDetail('Preferred foot', player.preferred_foot),
        createDetail('Market value', formatCurrency(player.market_value_eur))
    );

    const statsHeading = document.createElement('h2');
    statsHeading.textContent = `${season} season`;
    const stats = document.createElement('dl');
    stats.className = 'profile-stats';
    stats.append(
        createDetail('Appearances', player.appearances ?? 0),
        createDetail('Minutes', player.minutes ?? 0),
        createDetail('Goals', player.goals ?? 0),
        createDetail('Assists', player.assists ?? 0),
        createDetail('Yellow cards', player.yellow_cards ?? 0),
        createDetail('Red cards', player.red_cards ?? 0)
    );

    profile.replaceChildren(hero, details, statsHeading, stats);
    profile.hidden = false;
    status.textContent = '';
}

async function loadPlayer() {
    const id = new URLSearchParams(window.location.search).get('id');
    const season = document.querySelector('#season-select').value;
    const status = document.querySelector('#profile-status');
    if (!id || !/^\d+$/.test(id) || Number(id) < 1) {
        status.textContent = 'A valid player ID is required.';
        return;
    }

    try {
        const response = await fetch(
            `/api/players/${encodeURIComponent(id)}?season=${encodeURIComponent(season)}`
        );
        const result = await response.json();
        if (!response.ok) {
            throw new Error(result.error || 'Could not load this player.');
        }
        renderPlayer(result.data, result.season);
        document.title = `${result.data.first_name} ${result.data.last_name} | FootyDex`;
    } catch (error) {
        status.textContent = error.message;
    }
}

window.addEventListener('footydex:seasonchange', loadPlayer);
window.addEventListener('online', updateNetworkStatus);
window.addEventListener('offline', updateNetworkStatus);
updateNetworkStatus();
window.footyDexSeasonReady
    .then(loadPlayer)
    .catch((error) => {
        document.querySelector('#profile-status').textContent = error.message;
    });

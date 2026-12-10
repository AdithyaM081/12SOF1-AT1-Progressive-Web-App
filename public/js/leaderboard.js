const metricLabels = {
    goals: 'Goals',
    assists: 'Assists',
    appearances: 'Appearances',
    minutes: 'Minutes',
    market_value_eur: 'Market value'
};

const metricSelect = document.querySelector('#metric');
const rows = document.querySelector('#leaderboard-rows');
const statusMessage = document.querySelector('#leaderboard-status');

function updateNetworkStatus() {
    const status = document.querySelector('#network-status');
    status.textContent = navigator.onLine ? 'Online' : 'Offline';
    status.classList.toggle('is-offline', !navigator.onLine);
}

function formatMetric(value, metric) {
    if (metric === 'market_value_eur') {
        return new Intl.NumberFormat('en-GB', {
            style: 'currency',
            currency: 'EUR',
            maximumFractionDigits: 0,
            notation: 'compact'
        }).format(value);
    }
    return new Intl.NumberFormat('en-GB').format(value);
}

function createCell(text) {
    const cell = document.createElement('td');
    cell.textContent = text;
    return cell;
}

function createPlayerRow(player, rank, metric) {
    const row = document.createElement('tr');
    row.append(createCell(String(rank)));

    const nameCell = document.createElement('td');
    const link = document.createElement('a');
    const profileUrl = new URL('/player.html', window.location.origin);
    profileUrl.searchParams.set('id', player.player_id);
    profileUrl.searchParams.set('season', document.querySelector('#season-select').value);
    link.href = `${profileUrl.pathname}${profileUrl.search}`;
    link.textContent = `${player.first_name} ${player.last_name}`;
    nameCell.append(link);
    row.append(nameCell);

    row.append(
        createCell(player.club),
        createCell(player.nation),
        createCell(formatMetric(player.value, metric))
    );
    return row;
}

async function loadLeaderboard() {
    const metric = metricSelect.value;
    const season = document.querySelector('#season-select').value;
    document.querySelector('#value-heading').textContent = metricLabels[metric];
    statusMessage.textContent = 'Loading leaderboard...';
    rows.replaceChildren();

    try {
        const response = await fetch(
            `/api/leaderboards?metric=${encodeURIComponent(metric)}&limit=10&season=${encodeURIComponent(season)}`
        );
        const result = await response.json();
        if (!response.ok) {
            throw new Error(result.error || 'Could not load the leaderboard.');
        }
        if (!Array.isArray(result.data)) {
            throw new Error('The server returned an invalid leaderboard.');
        }

        rows.replaceChildren(...result.data.map((player, index) =>
            createPlayerRow(player, index + 1, metric)
        ));
        statusMessage.textContent = result.data.length
            ? `${result.season} season · Top ${result.data.length}`
            : 'No leaderboard data is available.';
    } catch (error) {
        statusMessage.textContent = error.message;
    }
}

metricSelect.addEventListener('change', loadLeaderboard);
window.addEventListener('footydex:seasonchange', loadLeaderboard);
window.addEventListener('online', updateNetworkStatus);
window.addEventListener('offline', updateNetworkStatus);
updateNetworkStatus();
window.footyDexSeasonReady
    .then(loadLeaderboard)
    .catch((error) => {
        statusMessage.textContent = error.message;
    });

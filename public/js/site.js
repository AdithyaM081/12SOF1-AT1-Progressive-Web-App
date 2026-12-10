const themeToggle = document.querySelector('#theme-toggle');
const seasonSelect = document.querySelector('#season-select');

function applyTheme(theme) {
    const isDark = theme === 'dark';
    document.documentElement.dataset.theme = isDark ? 'dark' : 'light';
    themeToggle.textContent = isDark ? 'Light mode' : 'Dark mode';
    themeToggle.setAttribute('aria-pressed', String(isDark));
    themeToggle.setAttribute('aria-label', `Switch to ${isDark ? 'light' : 'dark'} mode`);
    localStorage.setItem('footydex-theme', isDark ? 'dark' : 'light');
}

themeToggle.addEventListener('click', () => {
    applyTheme(document.documentElement.dataset.theme === 'dark' ? 'light' : 'dark');
});
applyTheme(localStorage.getItem('footydex-theme') || 'light');

function updateSeasonUrl(season) {
    const url = new URL(window.location.href);
    url.searchParams.set('season', season);
    window.history.replaceState(null, '', `${url.pathname}${url.search}${url.hash}`);
}

window.footyDexSeasonReady = (async () => {
    const response = await fetch('/api/seasons');
    if (!response.ok) {
        throw new Error('Could not load available seasons.');
    }

    const result = await response.json();
    if (!Array.isArray(result.data) || result.data.length === 0) {
        throw new Error('No season data is available.');
    }

    seasonSelect.replaceChildren();
    for (const season of result.data) {
        const option = document.createElement('option');
        option.value = season;
        option.textContent = season;
        seasonSelect.append(option);
    }

    const urlSeason = new URLSearchParams(window.location.search).get('season');
    const storedSeason = localStorage.getItem('footydex-season');
    const preferredSeason = urlSeason || storedSeason;
    seasonSelect.value = result.data.includes(preferredSeason)
        ? preferredSeason
        : result.data[0];
    localStorage.setItem('footydex-season', seasonSelect.value);
    updateSeasonUrl(seasonSelect.value);
    return seasonSelect.value;
})();

seasonSelect.addEventListener('change', () => {
    const { value } = seasonSelect;
    localStorage.setItem('footydex-season', value);
    updateSeasonUrl(value);
    window.dispatchEvent(new CustomEvent('footydex:seasonchange', {
        detail: { season: value }
    }));
});

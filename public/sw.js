const CACHE_NAME = 'footydex-v2';
const APP_SHELL = [
    '/',
    '/index.html',
    '/player.html',
    '/leaderboard.html',
    '/offline.html',
    '/css/style.css',
    '/js/app.js',
    '/js/player.js',
    '/js/leaderboard.js',
    '/js/site.js',
    '/js/pwa.js',
    '/manifest.json',
    '/icons/footydex.svg'
];

self.addEventListener('install', (event) => {
    event.waitUntil(
        caches.open(CACHE_NAME)
            .then((cache) => cache.addAll(APP_SHELL))
            .then(() => self.skipWaiting())
    );
});

self.addEventListener('activate', (event) => {
    event.waitUntil(
        caches.keys()
            .then((cacheNames) => Promise.all(
                cacheNames
                    .filter((cacheName) => cacheName.startsWith('footydex-') && cacheName !== CACHE_NAME)
                    .map((cacheName) => caches.delete(cacheName))
            ))
            .then(() => self.clients.claim())
    );
});

async function fetchAndCache(request) {
    const cache = await caches.open(CACHE_NAME);
    try {
        const response = await fetch(request);
        if (response.ok) {
            await cache.put(request, response.clone());
        }
        return response;
    } catch (error) {
        const cached = await cache.match(request);
        if (cached) {
            return cached;
        }
        if (request.url.includes('/api/')) {
            return new Response(JSON.stringify({ error: 'Offline and no saved response is available.' }), {
                status: 503,
                headers: { 'Content-Type': 'application/json' }
            });
        }
        throw error;
    }
}

async function fetchPage(request) {
    try {
        const response = await fetch(request);
        if (response.ok) {
            const cache = await caches.open(CACHE_NAME);
            await cache.put(request, response.clone());
        }
        return response;
    } catch (error) {
        const url = new URL(request.url);
        const cachedPage = await caches.match(url.pathname);
        if (cachedPage) {
            return cachedPage;
        }
        const offlinePage = await caches.match('/offline.html');
        if (offlinePage) {
            return offlinePage;
        }
        throw error;
    }
}

self.addEventListener('fetch', (event) => {
    const { request } = event;
    const url = new URL(request.url);
    if (request.method !== 'GET' || url.origin !== self.location.origin) {
        return;
    }

    if (request.mode === 'navigate') {
        event.respondWith(fetchPage(request));
    } else {
        event.respondWith(fetchAndCache(request));
    }
});

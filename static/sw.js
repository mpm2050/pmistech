const CACHE_NAME = 'pmme-pwa-v3';
const OFFLINE_URL = '/offline.html';
const PRECACHE_URLS = [
  '/',
  '/about/',
  '/categories/',
  '/tags/',
  OFFLINE_URL,
  '/css/style.css',
  '/css/pure-min.css',
  '/css/redlounge.css',
  '/css/pagination.css',
  '/img/favicon.png',
  '/images/android-chrome-192x192.png'
];

function cacheSuccessfulResponse(request, response) {
  if (!response.ok) {
    return Promise.resolve(response);
  }

  return caches.open(CACHE_NAME)
    .then((cache) => cache.put(request, response.clone()))
    .then(() => response)
    .catch((error) => {
      console.warn('Unable to cache response:', request.url, error);
      return response;
    });
}

function getCachedResponse(request) {
  return caches.open(CACHE_NAME).then((cache) => cache.match(request));
}

self.addEventListener('install', (event) => {
  event.waitUntil(
    caches.open(CACHE_NAME).then((cache) => Promise.all(
      PRECACHE_URLS.map((url) => fetch(url)
        .then((response) => {
          if (!response.ok) {
            console.warn('Unable to precache resource:', url, response.status);
            return;
          }
          return cache.put(url, response);
        })
        .catch((error) => {
          console.warn('Unable to precache resource:', url, error);
        }))
    )).then(() => self.skipWaiting())
  );
});

self.addEventListener('activate', (event) => {
  event.waitUntil(
    caches.keys().then((keys) => Promise.all(
      keys.filter((key) => key.startsWith('pmme-pwa-') && key !== CACHE_NAME)
        .map((key) => caches.delete(key))
    )).then(() => self.clients.claim())
  );
});

self.addEventListener('fetch', (event) => {
  const { request } = event;

  if (request.method !== 'GET') {
    return;
  }

  const url = new URL(request.url);
  if (url.origin !== self.location.origin) {
    return;
  }

  event.respondWith(
    fetch(request)
      .then((response) => cacheSuccessfulResponse(request, response))
      .catch(() => getCachedResponse(request).then((cached) => {
        if (cached) {
          return cached;
        }

        if (request.mode === 'navigate') {
          return getCachedResponse(OFFLINE_URL).then(
            (offlinePage) => offlinePage || Response.error()
          );
        }

        return Response.error();
      }))
  );
});

self.addEventListener('push', (event) => {
  const data = event.data?.json() || {};
  const options = {
    body: data.body || 'New content is available',
    icon: '/images/android-chrome-192x192.png',
    badge: '/images/android-chrome-192x192.png',
    tag: 'new-post',
    data: {
      url: typeof data.url === 'string' ? data.url : OFFLINE_URL
    }
  };

  event.waitUntil(
    self.registration.showNotification(data.title || 'PMME', options)
  );
});

// {"Test": "push message from DevTools","url":"http://localhost:1313/coding-test-0002/", 
// "message":"Hi ALL"}

self.addEventListener('notificationclick', (event) => {
  event.notification.close();
 console.log("Console notofication was clicked")
  const notificationUrl = event.notification.data?.url;
  let targetUrl = new URL(OFFLINE_URL, self.location.origin);

  if (typeof notificationUrl === 'string') {
    try {
      const candidateUrl = new URL(notificationUrl, self.location.origin);
      if (candidateUrl.origin === self.location.origin) {
        targetUrl = candidateUrl;
      }
    } catch (error) {
      console.warn('Ignoring invalid notification URL:', error);
    }
  }

  event.waitUntil(
    self.clients.matchAll({ type: 'window', includeUncontrolled: true }).then((windowClients) => {
      const client = windowClients.find(
        (windowClient) => new URL(windowClient.url).origin === targetUrl.origin
      );

      if (client) {
        return client.navigate(targetUrl.href).then((navigatedClient) =>
          (navigatedClient || client).focus()
        );
      }

      return self.clients.openWindow(targetUrl.href);
    })
  );
});

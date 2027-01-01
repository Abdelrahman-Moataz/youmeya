'use strict';
const MANIFEST = 'flutter-app-manifest';
const TEMP = 'flutter-temp-cache';
const CACHE_NAME = 'flutter-app-cache';

const RESOURCES = {"main.dart.js": "61def83af78e36955b46ac8e9327bcfe",
"manifest.json": "9690358f4199a6f7146df8936f3e3331",
"version.json": "9bd1b1cf9d6e1cf48ae7ef9e0d0d5cb1",
"index.html": "72b8e91368b79ebd8e59dcc77b9aa289",
"/": "72b8e91368b79ebd8e59dcc77b9aa289",
"canvaskit/canvaskit.js.symbols": "48c83a2ce573d9692e8d970e288d75f7",
"canvaskit/canvaskit.js": "66177750aff65a66cb07bb44b8c6422b",
"canvaskit/skwasm.js.symbols": "262f4827a1317abb59d71d6c587a93e2",
"canvaskit/canvaskit.wasm": "1f237a213d7370cf95f443d896176460",
"canvaskit/skwasm.wasm": "9f0c0c02b82a910d12ce0543ec130e60",
"canvaskit/chromium/canvaskit.js.symbols": "a012ed99ccba193cf96bb2643003f6fc",
"canvaskit/chromium/canvaskit.js": "671c6b4f8fcc199dcc551c7bb125f239",
"canvaskit/chromium/canvaskit.wasm": "b1ac05b29c127d86df4bcfbf50dd902a",
"canvaskit/skwasm.worker.js": "89990e8c92bcb123999aa81f7e203b1c",
"canvaskit/skwasm.js": "694fda5704053957c2594de355805228",
"flutter_bootstrap.js": "997fefea30788ce5b7287321d89264e3",
"assets/shaders/ink_sparkle.frag": "ecc85a2e95f5e9f53123dcaf8cb9b6ce",
"assets/NOTICES": "f1fe4b1f8c6b79d933f646435a9c8517",
"assets/AssetManifest.json": "511730fe94fb3eb33612c134e3d34175",
"assets/AssetManifest.bin": "6c5b395beb786276c2256345f7310745",
"assets/FontManifest.json": "ecad1d530bfaaa632b63ee3d4b614c1b",
"assets/packages/emoji_rating_bar/assets/ic_good.png": "3bc75505d46ee0db68b0aef02edbcfca",
"assets/packages/emoji_rating_bar/assets/ic_worried.png": "6ed7726a11314808dd153f8cc59a3c2c",
"assets/packages/emoji_rating_bar/assets/ic_surprised.png": "f667fbede2644fc39e045dce43881913",
"assets/packages/emoji_rating_bar/assets/ic_poor.png": "3d31c1f6037eee6b606523ce95d26b84",
"assets/packages/emoji_rating_bar/assets/ic_smile.png": "690daa870ae06e44bde3b208cd0a3a74",
"assets/packages/emoji_rating_bar/assets/ic_ambitious.png": "d485e42bfc5d6bffa6d9399cc67173a2",
"assets/packages/emoji_rating_bar/assets/ic_average.png": "d27c48f782b0b272b68f372ef0fe8849",
"assets/packages/emoji_rating_bar/assets/ic_sad.png": "7312378ffb3a638e8532959915d04729",
"assets/packages/emoji_rating_bar/assets/ic_worst.png": "afab358546b588b2231c3414ba90a97a",
"assets/packages/emoji_rating_bar/assets/ic_excellent.png": "21b9da19ab2b69238c4f1aa3b17c1b83",
"assets/packages/cupertino_icons/assets/CupertinoIcons.ttf": "e986ebe42ef785b27164c36a9abc7818",
"assets/packages/social_auth_buttons/images/twitter_logo_black.svg": "c9c9e988ef2eb7f4e4b822a868e51a8c",
"assets/packages/social_auth_buttons/images/google_logo.svg": "ca4db658c89e085ac233ab143ba24ef2",
"assets/packages/social_auth_buttons/images/microsoft_logo.svg": "0e930095d400818553bb756b4859ecaa",
"assets/packages/social_auth_buttons/images/envelope_logo_white.svg": "648cb15c53a8ba9c81c6b08414ad3c1b",
"assets/packages/social_auth_buttons/images/envelope_logo_black.svg": "429715ea37914169e83480e741eca9a2",
"assets/packages/social_auth_buttons/images/twitter_logo_white.svg": "d5d2a76f46422c807c291df9aac4ba62",
"assets/packages/social_auth_buttons/images/apple_logo_black.svg": "3cb17ba80c72c9628451be4201050f2b",
"assets/packages/social_auth_buttons/images/github_logo_black.svg": "27f2fe479fd08f2d07cc6df4bc3ebe39",
"assets/packages/social_auth_buttons/images/github_logo_white.svg": "43b4490b197ef8e4c37fe17b96ac211b",
"assets/packages/social_auth_buttons/images/apple_logo_white.svg": "6dddb59bb8ea15e4f4b1f13a067b3503",
"assets/packages/social_auth_buttons/images/facebook_logo_white.svg": "ebe6282d738bb5b97fc0416e42d0d0f8",
"assets/packages/social_auth_buttons/images/facebook_logo_blue.svg": "28e9b73ce4ff0f3032ed3592d781f624",
"assets/fonts/MaterialIcons-Regular.otf": "7c15afa161560093ae69bbdf4fe8047e",
"assets/AssetManifest.bin.json": "85e56c6a3afa05e9e3ac7b2cd43559a0",
"assets/assets/services/packages.png": "b140fd37e6b77b28114732ddf3dc0adc",
"assets/assets/services/dry%2520clean%2520and%2520iron.png": "cade8cec1d85b51c60635b253f31bb5a",
"assets/assets/services/Deep%2520cleaning.png": "d1cf8c659d768b5ff123f38e0df1e65c",
"assets/assets/services/dry%2520clean.png": "8e4d456eef49d1156a17372b73467f96",
"assets/assets/services/furnitureCleaning.png": "bf21590833b2e9d2ccf57ddc8d059af6",
"assets/assets/services/Normal%2520Cleaning.png": "4374fc3dba0aeea877e86d5c37364a1d",
"assets/assets/Yellow%2520Modern%2520Coming%2520Soon%2520(Poster).png": "cb75a3d388a04f6f95c9871b7cdbb2cb",
"assets/assets/fonts/Inter-ExtraLight.ttf": "7a177fa21fece72dfaa5639d8f1c114a",
"assets/assets/fonts/Inter-Medium.ttf": "cad1054327a25f42f2447d1829596bfe",
"assets/assets/fonts/Inter-Thin.ttf": "4558ff85abeab91af24c86aab81509a7",
"assets/assets/fonts/Inter-Light.ttf": "a3fe4e0f9fdf3119c62a34b1937640dd",
"assets/assets/fonts/Inter-Regular.ttf": "ea5879884a95551632e9eb1bba5b2128",
"assets/assets/fonts/Outfit-Medium.ttf": "3c88ad79f2a55beb1ffa8f68d03321e3",
"assets/assets/fonts/Inter-Black.ttf": "118c5868c7cc1370fcf5a1fc2f569883",
"assets/assets/fonts/Inter-ExtraBold.ttf": "72ac147c98056996b2a31e95a56d6e66",
"assets/assets/fonts/Inter-SemiBold.ttf": "465266b2b986e33ef7e395f4df87b300",
"assets/assets/fonts/Inter-Bold.ttf": "ba74cc325d5f67d0efbeda51616352db",
"assets/assets/House-Cleaning-In-Petaling-Jaya%25201.png": "3aa93faf4f68afcbfc8ebc73a544a872",
"assets/assets/images/IronOnly.png": "b7c2ea821a8ead77471940a0a3c7fde3",
"assets/assets/images/Dry%2520clean%2520&%2520iron.png": "0cafc10bbbb5980c3c0ae53028910129",
"assets/assets/images/heroImg.png": "61376d4964b9f622f92817df741725e3",
"assets/assets/images/No%2520connection-bro%25201.png": "989568ab0dae74d0e70a4417af421149",
"assets/assets/images/confirmation.png": "205bbbad0b4c2783847ac78633fda0ee",
"assets/assets/images/offer.png": "c6f72eb7945789b7771b3f895cd64a0f",
"assets/assets/images/normalCleaing.png": "0f047fcae23b00503e8b3560a600e3c3",
"assets/assets/images/bbgg.png": "b9c7003f36fde001f8121447cb01bb54",
"assets/assets/images/image.png": "d44cd190ae10cc5a08c66757d3768abc",
"assets/assets/images/image%25201.png": "ecbfbc753fe8c5ec26cd0c14293373ec",
"assets/assets/images/YoumeyaLogo.png": "ef2d5da671c0c9ea225dc95105daf3b4",
"assets/assets/images/bannerr.png": "11e2d358a5d0622245271da576dce090",
"assets/assets/images/onbo%25202.png": "df861b1424ddfddec58d8e6e240027c4",
"assets/assets/images/banner.png": "a13a24534c8e74eda94ecc7a45e9b61b",
"assets/assets/images/onbo%25203.png": "18fa89f558c99203f96aae82893f9501",
"assets/assets/images/shirt.png": "8bf5652e8f69989bfd29982fe4875613",
"assets/assets/images/Visa.png": "e6e20f12f935726faf42bad8902e2552",
"assets/assets/images/AppLogo.png": "e32ec0cf52c267cb4e1be72e80e6bfe8",
"assets/assets/images/onbo%25201.png": "4144d4dc19b70dff7a4d9d6d17a7292a",
"assets/assets/images/Group.png": "38e7b805d2fcafad640cf0f095aaa534",
"assets/assets/images/Location%2520tracking-bro%25201.png": "05142f79fd5c412987f6508b9aebb136",
"assets/assets/images/notifications.png": "eb826c1803e2e834f99b4bf401b55e05",
"assets/assets/images/SplashBg.png": "48531343a1debb3d099799d404829c28",
"assets/assets/images/Select-pana%25201.png": "12b6a470b17533e3de906f99337b7938",
"assets/assets/images/Logo.png": "2f9b10c66020c2cc45bfd5b9418fdfae",
"assets/assets/images/Laundry%2520and%2520dry.png": "b26cd0b41e1652addab9ad13eeb8bdc4",
"assets/assets/images/Relaxing%2520at%2520home-rafiki(1)%25201.png": "fce637cf6bc4cd2251ce358a3fd2d254",
"assets/assets/images/image%25203.png": "1bce1f457e9595b68372367b24ccb447",
"assets/assets/images/nLogo.png": "8f0537ea74057c8c2fb126c5ff7fbc42",
"flutter.js": "f393d3c16b631f36852323de8e583132",
"icons/Icon-maskable-512.png": "301a7604d45b3e739efc881eb04896ea",
"icons/Icon-maskable-192.png": "c457ef57daa1d16f64b27b786ec2ea3c",
"icons/Icon-192.png": "ac9a721a12bbc803b44f645561ecb1e1",
"icons/Icon-512.png": "96e752610906ba2a93c65f8abe1645f1",
"favicon.png": "5dcef449791fa27946b3d35ad8803796"};
// The application shell files that are downloaded before a service worker can
// start.
const CORE = ["main.dart.js",
"index.html",
"flutter_bootstrap.js",
"assets/AssetManifest.bin.json",
"assets/FontManifest.json"];

// During install, the TEMP cache is populated with the application shell files.
self.addEventListener("install", (event) => {
  self.skipWaiting();
  return event.waitUntil(
    caches.open(TEMP).then((cache) => {
      return cache.addAll(
        CORE.map((value) => new Request(value, {'cache': 'reload'})));
    })
  );
});
// During activate, the cache is populated with the temp files downloaded in
// install. If this service worker is upgrading from one with a saved
// MANIFEST, then use this to retain unchanged resource files.
self.addEventListener("activate", function(event) {
  return event.waitUntil(async function() {
    try {
      var contentCache = await caches.open(CACHE_NAME);
      var tempCache = await caches.open(TEMP);
      var manifestCache = await caches.open(MANIFEST);
      var manifest = await manifestCache.match('manifest');
      // When there is no prior manifest, clear the entire cache.
      if (!manifest) {
        await caches.delete(CACHE_NAME);
        contentCache = await caches.open(CACHE_NAME);
        for (var request of await tempCache.keys()) {
          var response = await tempCache.match(request);
          await contentCache.put(request, response);
        }
        await caches.delete(TEMP);
        // Save the manifest to make future upgrades efficient.
        await manifestCache.put('manifest', new Response(JSON.stringify(RESOURCES)));
        // Claim client to enable caching on first launch
        self.clients.claim();
        return;
      }
      var oldManifest = await manifest.json();
      var origin = self.location.origin;
      for (var request of await contentCache.keys()) {
        var key = request.url.substring(origin.length + 1);
        if (key == "") {
          key = "/";
        }
        // If a resource from the old manifest is not in the new cache, or if
        // the MD5 sum has changed, delete it. Otherwise the resource is left
        // in the cache and can be reused by the new service worker.
        if (!RESOURCES[key] || RESOURCES[key] != oldManifest[key]) {
          await contentCache.delete(request);
        }
      }
      // Populate the cache with the app shell TEMP files, potentially overwriting
      // cache files preserved above.
      for (var request of await tempCache.keys()) {
        var response = await tempCache.match(request);
        await contentCache.put(request, response);
      }
      await caches.delete(TEMP);
      // Save the manifest to make future upgrades efficient.
      await manifestCache.put('manifest', new Response(JSON.stringify(RESOURCES)));
      // Claim client to enable caching on first launch
      self.clients.claim();
      return;
    } catch (err) {
      // On an unhandled exception the state of the cache cannot be guaranteed.
      console.error('Failed to upgrade service worker: ' + err);
      await caches.delete(CACHE_NAME);
      await caches.delete(TEMP);
      await caches.delete(MANIFEST);
    }
  }());
});
// The fetch handler redirects requests for RESOURCE files to the service
// worker cache.
self.addEventListener("fetch", (event) => {
  if (event.request.method !== 'GET') {
    return;
  }
  var origin = self.location.origin;
  var key = event.request.url.substring(origin.length + 1);
  // Redirect URLs to the index.html
  if (key.indexOf('?v=') != -1) {
    key = key.split('?v=')[0];
  }
  if (event.request.url == origin || event.request.url.startsWith(origin + '/#') || key == '') {
    key = '/';
  }
  // If the URL is not the RESOURCE list then return to signal that the
  // browser should take over.
  if (!RESOURCES[key]) {
    return;
  }
  // If the URL is the index.html, perform an online-first request.
  if (key == '/') {
    return onlineFirst(event);
  }
  event.respondWith(caches.open(CACHE_NAME)
    .then((cache) =>  {
      return cache.match(event.request).then((response) => {
        // Either respond with the cached resource, or perform a fetch and
        // lazily populate the cache only if the resource was successfully fetched.
        return response || fetch(event.request).then((response) => {
          if (response && Boolean(response.ok)) {
            cache.put(event.request, response.clone());
          }
          return response;
        });
      })
    })
  );
});
self.addEventListener('message', (event) => {
  // SkipWaiting can be used to immediately activate a waiting service worker.
  // This will also require a page refresh triggered by the main worker.
  if (event.data === 'skipWaiting') {
    self.skipWaiting();
    return;
  }
  if (event.data === 'downloadOffline') {
    downloadOffline();
    return;
  }
});
// Download offline will check the RESOURCES for all files not in the cache
// and populate them.
async function downloadOffline() {
  var resources = [];
  var contentCache = await caches.open(CACHE_NAME);
  var currentContent = {};
  for (var request of await contentCache.keys()) {
    var key = request.url.substring(origin.length + 1);
    if (key == "") {
      key = "/";
    }
    currentContent[key] = true;
  }
  for (var resourceKey of Object.keys(RESOURCES)) {
    if (!currentContent[resourceKey]) {
      resources.push(resourceKey);
    }
  }
  return contentCache.addAll(resources);
}
// Attempt to download the resource online before falling back to
// the offline cache.
function onlineFirst(event) {
  return event.respondWith(
    fetch(event.request).then((response) => {
      return caches.open(CACHE_NAME).then((cache) => {
        cache.put(event.request, response.clone());
        return response;
      });
    }).catch((error) => {
      return caches.open(CACHE_NAME).then((cache) => {
        return cache.match(event.request).then((response) => {
          if (response != null) {
            return response;
          }
          throw error;
        });
      });
    })
  );
}

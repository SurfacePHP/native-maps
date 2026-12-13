# surfacephp/native-maps

Display an interactive map in a native Android dialog, or launch external map apps.
No WebView, JavaScript, location permission or API key is needed.

Android 13+ · MIT. Install from a private Composer repository and rebuild the app.
Each call returns a `Surface\NativeRequest`; handle errors and cancellation.

```php
use Surface\NativeMaps\NativeMaps;

NativeMaps::open(48.85837, 2.29448, 'Tour Eiffel', zoom: 14);
```

- `NativeMaps::open(float $latitude, float $longitude, string $label = '', int $zoom = 14)` opens a native map with a marker, drag, double-tap zoom, zoom buttons and recenter. Latitude ±85.05112878, longitude ±180, zoom 2–19. Resolves on opening, not on tile download.
- `NativeMaps::show(float $latitude, float $longitude, string $label = '')` hands off to an external app.
- `NativeMaps::directions(float $latitude, float $longitude)`
- `NativeMaps::search(string $query)`

The embedded view fetches visible tiles from `tile.openstreetmap.org` over HTTPS.
Tile coordinates identify the viewed area. Tiles are cached for seven days;
stale tiles remain usable on network failure. Map data © [OpenStreetMap contributors](https://www.openstreetmap.org/copyright).
The public [tile service](https://operations.osmfoundation.org/policies/tiles/) is best effort and not for bulk or offline downloads.

# surfacephp/native-maps

Map markers and directions using external map apps. Directions open a Maps URL from the current location. Returns true on handoff, not arrival. No embedded map or location permission.

Android 13+ · MIT. Install from a private Composer repository and rebuild the app.
Each call returns a `Surface\NativeRequest`; handle errors and cancellation.

```php
use Surface\NativeMaps\NativeMaps;
```

- `NativeMaps::show(float $latitude, float $longitude, string $label = '')`
- `NativeMaps::directions(float $latitude, float $longitude)`
- `NativeMaps::search(string $query)`

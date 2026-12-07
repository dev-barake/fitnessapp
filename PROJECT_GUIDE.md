# Pulse Fitness project guide

## App structure

Pulse Fitness is a Flutter/GetX fitness dashboard with four tabs:

- `HomeScreen`: daily rings, summary cards, weekly chart, and recent activity.
- `ActivityScreen`: detailed view of shared daily totals.
- `WorkoutsScreen`: walking, running, cycling, and strength-training entry points.
- `ProfileScreen`: theme and profile preference placeholders.

`FitnessController` is the shared state layer. It owns the active workout, GPS trace, pedometer steps, calorie estimate, selected workout area, and completed session history.

## Current workout flow

1. The user chooses a workout category.
2. `WorkoutSetupScreen` collects a time or distance target. Strength training is time-based.
3. Outdoor workouts request location permission and obtain the current starting area.
4. `WorkoutSessionScreen` starts the timer. Walking reads steps from `pedometer`; outdoor routes read position updates from the `location` package.
5. The route is drawn with `flutter_map` over OpenStreetMap raster tiles. `flutter_map_location_marker` renders the live device marker, `latlong2` stores coordinates and measures distance, and a `PolylineLayer` draws the route.
6. `http` calls Nominatim reverse geocoding once when the starting area is selected so the UI can show a readable area name.
7. Finishing creates a `WorkoutRecord`. Home and Activity rebuild from the same controller totals.

Calories are estimates using MET values and the configured 70 kg user weight. They are progress estimates, not medical measurements.

## OpenStreetMap usage

The map uses the official HTTPS tile URL:

```text
https://tile.openstreetmap.org/{z}/{x}/{y}.png
```

The map includes visible `OpenStreetMap contributors` attribution and identifies the app with the `com.example.fitness` User-Agent package name. The app does not use a Google Maps key.

OpenStreetMap’s public tile service is best-effort and capacity-limited. The app must not bulk-download tiles, disable caching headers, or use the service for high-volume production traffic. For a public release with significant usage, use a dedicated OSM-derived tile provider or self-host tiles. See the [OSM tile usage policy](https://operations.osmfoundation.org/policies/tiles/).

Nominatim is used only for one reverse-geocoding request when a workout area is selected. If the app grows, move geocoding behind a service with an explicit usage policy and rate limiting.

## Packages and their roles

- `get`: dependency injection, observable state, navigation, and theme switching.
- `flutter_map`: map camera, OSM tile layer, markers, and polylines.
- `flutter_map_location_marker`: current-location marker and heading layer.
- `latlong2`: geographic coordinates and distance calculations.
- `location`: permission checks, current location, and live position stream.
- `http`: Nominatim reverse-geocoding request.
- `flutter_polyline_points`: retained as an adapter for future encoded routes from a compatible routing provider. The live OSM trace uses raw GPS points and does not call Google routing APIs.
- `geolocator`: still required by `flutter_map_location_marker` for its default location stream.
- `pedometer`: walking step events.
- `fl_chart`: weekly activity chart.
- `shared_preferences`, `get_storage`, `sqflite`: available persistence options; session history is currently held in memory.
- `health`: available for future Health Connect/Apple Health sync.
- `flutter_local_notifications`: available for future workout and goal reminders.
- Other installed packages support future profile, sharing, calendar, device, and connectivity features.

## Permissions

Android and iOS location permissions are declared. Foreground location is requested only when an outdoor workout starts. Background tracking is not enabled yet; adding it would require a separate product decision, foreground-service notification, platform review, and updated privacy disclosures.

## Known limitations and next phases

- Session history and user settings are not persisted yet.
- GPS smoothing, pause/resume, route recovery, and background tracking are future work.
- “Other runners nearby” needs a backend, authenticated accounts, consent, coarse-location sharing, abuse controls, and a privacy/safety review. It should not expose precise live locations directly from devices.
- `flutter_polyline_points` can support a future encoded-route adapter, but OSM map display and live route tracking do not require Google APIs.

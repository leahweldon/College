# Assignment 2 - Browser-Based Urban Sensor Collection

**Individual implementation · October 2025**

The initial *Urban Data Logger* captures GPS positions and motion measurements through browser APIs on a smartphone. It displays a live Leaflet map, sensor charts and a recent-readings table, then exports the session as a CSV file. This version stores data in browser memory during capture and does **not** upload readings to Firebase.

![Original architecture diagram: device sensors to in-memory collection and CSV export](assets/data-flow.png)

## Implementation

| Component | Role |
|---|---|
| [`src/App.vue`](app/src/App.vue) | Sensor permissions, sampling, live visualisation and data export |
| [`src/main.ts`](app/src/main.ts) | Vue application entry point |
| [`package.json`](app/package.json) | Vite, Vue, Leaflet and Chart.js dependencies |

The [recorded CSV schema](DATA-SCHEMA.md) contains timestamps, location and accuracy measurements, speed, accelerometer data, a pseudonymous device ID and optional user annotations. The original assignment report documents a roughly 20-minute capture session (768 GPS and 5,546 motion records). These counts come from the **historical submitted report**, not a new verification run.

## Run locally

```bash
cd app
npm ci
npm run dev
```

Visit the local address printed by Vite. On mobile devices, geolocation and motion permissions require suitable browser and secure-context support; a local desktop browser may not expose all sensors.

## Data handling

**Raw exported journeys are deliberately not included.** Precise GPS paths, timestamps and device/session identifiers can be personally identifying even when a person's name is omitted. The public archive preserves the application and its data schema, not the real route.

[← Module overview](../README.md) · [Security notes](../SECURITY.md)

# Assignment 3 - Real-Time Sensor and Weather Ingestion

**Individual implementation · November 2025**

The second version extends the Urban Data Logger with **Firebase Realtime Database** persistence and an external weather feed. Browser-collected GPS and motion measurements are grouped by session; the application periodically retrieves current conditions from Open-Meteo and stores these observations separately.

## Architecture

**Device measurements → Firebase**

![Original sensor ingestion diagram](assets/sensor-upload.png)

**Open-Meteo → Firebase**

![Original weather ingestion diagram](assets/weather-upload.png)

## Code

| Component | Responsibility |
|---|---|
| [`src/App.vue`](app/src/App.vue) | Sensor acquisition, CSV export, session uploads and weather requests |
| [`src/firebase.ts`](app/src/firebase.ts) | Firebase initialization using local environment values |
| [`package.json`](app/package.json) | Vue, Vite, Chart.js, Leaflet and Firebase dependencies |

The submission describes a mobile collection session involving approximately **2,622 uploaded sensor rows**, plus weather updates around two-minute intervals.

## Local setup

```bash
cd app
npm ci
cp .env.example .env.local
# Set your own isolated Firebase project values in .env.local.
npm run dev
```

Database access must be protected with appropriate authentication and security rules. See [security notes](../SECURITY.md) before using any live project.

The archived project contained the original Firebase web-configuration values; this publication copy replaces only that configuration with environment-variable lookups. The source does not include the original Firebase project details, real journey CSV, or Firebase console screenshots showing location records.

[← Module overview](../README.md)

<sub>[← CS7NS4 · Urban Computing](../README.md) · [Year 5](../../README.md)</sub>

# Assignment 3 · Real-time sensor and weather ingestion

**CS7NS4 · Urban Computing · Trinity College Dublin · Year 5 · November 2025**
**Vue · TypeScript · Firebase Realtime Database · Open-Meteo**

The second version of Urban Data Logger adds **Firebase Realtime Database** storage and live weather. GPS and motion readings are grouped into sessions and uploaded as they're recorded, and the app fetches the current weather from Open-Meteo every couple of minutes and stores it alongside.

## Architecture

**Device readings → Firebase**

![Sensor upload flow](assets/sensor-upload.png)

**Open-Meteo → Firebase**

![Weather upload flow](assets/weather-upload.png)

## Code

| File | Role |
|---|---|
| [`src/App.vue`](app/src/App.vue) | Sensor capture, CSV export, session uploads and weather requests |
| [`src/firebase.ts`](app/src/firebase.ts) | Firebase set-up from environment variables |
| [`package.json`](app/package.json) | Vue, Vite, Chart.js, Leaflet and Firebase dependencies |

My submitted report describes a recording session that uploaded about **2,622 sensor readings**, with a weather update roughly every two minutes.

## Running it

```bash
cd app
npm ci
cp .env.example .env.local
# Add your own Firebase project's settings to .env.local
npm run dev
```

Firebase settings are read from `.env.local`, so no project keys are stored in the repository. Use your own Firebase project with authentication and database rules set up; see the [security notes](../SECURITY.md).

---

<sub>[← Back to Urban Computing](../README.md) · [Year 5](../../README.md)</sub>

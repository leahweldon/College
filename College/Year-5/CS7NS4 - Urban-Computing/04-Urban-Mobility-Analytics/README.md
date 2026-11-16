# Assignment 4 - Urban Mobility Analytics Dashboard

**Individual final implementation · December 2025**

The final course iteration combines a mobile logger, Firebase session storage, a browser-side analytics module and a dashboard for reviewing recorded journeys. It adds movement-state classification, distance and speed statistics, weather context, heuristic event flags and risk-coloured route segments.

[![Cropped original dashboard metrics; precise route details excluded](assets/dashboard-metrics.jpg)](assets/dashboard-metrics.jpg)

*Cropped from an original assignment screenshot to show the visual design without reproducing a real GPS journey.*

## Architecture

```mermaid
flowchart TD
    G[Geolocation and DeviceMotion] --> L[LoggerView.vue]
    W[Open-Meteo current weather] --> L
    L --> F[(Firebase Realtime Database)]
    F --> A[analysis.ts in browser]
    A --> F
    F --> D[Dashboard.vue]
```

The analytics are implemented in **[`src/analysis.ts`](app/src/analysis.ts)** and executed by the client application; computed summaries are subsequently written to Firebase. This distinguishes the implementation from a server-side batch job or Firebase Cloud Function.

## Key components

| File | Implementation |
|---|---|
| [`LoggerView.vue`](app/src/LoggerView.vue) | Smartphone GPS and motion logging; session data and weather ingestion |
| [`analysis.ts`](app/src/analysis.ts) | Haversine distances, speed-based segments, motion-derived jerk estimate, heuristic risk and event classification |
| [`Dashboard.vue`](app/src/Dashboard.vue) | Session list, charts, Leaflet route map, insights and daily summaries |
| [`App.vue`](app/src/App.vue) | Navigation between the logger and dashboard |
| [`firebase.ts`](app/src/firebase.ts) | Configurable Firebase Realtime Database client |

## Analysis design

- **Movement:** Computes distances between GPS observations using the Haversine formula; derives average and peak speed and stopped/slow/moving time.
- **Motion:** Estimates one-axis jerk using successive X-acceleration samples, flags threshold-based braking and speed events.
- **Weather:** Aligns weather observations with mobility segments by timestamp.
- **Session interpretation:** Produces risk categories, a heuristic driving-style score, data-quality flags, event lists and short explanatory summaries.
- **Persistence:** Saves detailed results under `/analysis/{sessionId}` and summary records under `/sessions`, `/sessions_index` and `/daily_summaries`.

These heuristics are **not calibrated or independently validated indicators of actual driving safety**.

## Original visual evidence

[![Original dashboard event-log crop](assets/event-list.png)](assets/event-list.png)

The selected screenshots demonstrate the submitted interface. Raw GPS points, full route maps and the original 64 MB demonstration recording are kept out of the public portfolio because they expose a personal movement trace.

## Local setup

```bash
cd app
npm ci
cp .env.example .env.local
# Set your own isolated Firebase project values in .env.local.
npm run dev
```

An isolated Firebase project with suitable authorization and database rules is required for connected operations. A browser must also support the required location/motion sensor APIs.

The original source is preserved except for the Firebase web configuration, which uses environment values in the public version. The full personal-data reports and recordings are archived privately.

[← Module overview](../README.md) · [Security and privacy notes](../SECURITY.md)

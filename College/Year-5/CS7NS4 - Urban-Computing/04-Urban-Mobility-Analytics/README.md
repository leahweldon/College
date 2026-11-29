<sub>[← CS7NS4 · Urban Computing](../README.md) · [Year 5](../../README.md)</sub>

# Assignment 4 · Urban mobility analytics dashboard

**CS7NS4 · Urban Computing · Trinity College Dublin · Year 5 · December 2025**
**Vue · TypeScript · Firebase · Leaflet · Chart.js**

**[Live demo](https://leahweldon.github.io/urban-data-logger/)** · **[Standalone repository](https://github.com/leahweldon/urban-data-logger)**

The final version of Urban Data Logger: a phone logger, Firebase session storage, an analytics module that runs in the browser, and a dashboard for reviewing journeys. It classifies movement, calculates distance and speed statistics, adds weather context, flags events and colours route segments by risk.

[![Dashboard metrics](assets/dashboard-metrics.jpg)](assets/dashboard-metrics.jpg)

*Cropped to show the dashboard's design without revealing a real route.*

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

The analysis in **[`src/analysis.ts`](app/src/analysis.ts)** runs in the browser, and its results are written back to Firebase for the dashboard.

## Components

| File | Role |
|---|---|
| [`LoggerView.vue`](app/src/LoggerView.vue) | GPS and motion logging on the phone; session and weather uploads |
| [`analysis.ts`](app/src/analysis.ts) | Haversine distances, speed segments, jerk from acceleration, risk scoring and event detection |
| [`Dashboard.vue`](app/src/Dashboard.vue) | Session list, charts, Leaflet route map, insights and daily summaries |
| [`App.vue`](app/src/App.vue) | Navigation between the logger and the dashboard |
| [`firebase.ts`](app/src/firebase.ts) | Firebase Realtime Database client, configured from environment variables |

## Analysis

- **Movement:** distances between GPS points with the Haversine formula; average and peak speed; time spent stopped, slow and moving.
- **Motion:** jerk estimated from successive acceleration samples, with threshold-based braking and speed events.
- **Weather:** weather readings matched to journey segments by time.
- **Sessions:** risk categories, a driving-style score, data-quality flags, an event list and a short written summary.
- **Storage:** detailed results under `/analysis/{sessionId}`, and summaries under `/sessions`, `/sessions_index` and `/daily_summaries`.

The risk and driving-style scores are rule-based, built to show the geospatial analysis and data fusion.

## Event log

[![The dashboard's event log](assets/event-list.png)](assets/event-list.png)

Raw GPS data, full route maps and the demo video aren't included because they show a real person's movements.

## Running it

```bash
cd app
npm ci
cp .env.example .env.local
# Add your own Firebase project's settings to .env.local
npm run dev
```

You'll need your own Firebase project with authentication and database rules, and a browser with location and motion sensor support. See the [security notes](../SECURITY.md).

---

<sub>[← Back to Urban Computing](../README.md) · [Year 5](../../README.md)</sub>

# CS7NS4 — Urban Computing

**Trinity College Dublin · M.C.S. Computer Science · Year 5 · 2025–2026**  
**Smart cities · Mobile sensing · Vue 3 · TypeScript · Firebase Realtime Database · Geospatial analytics**

A progression of four assignments exploring how urban data can be **understood, collected, integrated and interpreted**. The practical work develops a browser-based *Urban Data Logger* from an on-device sensor capture tool into a connected urban-mobility analytics application.

The project spans smartphone sensing, streaming data, open weather feeds, cloud persistence, heuristic analytics and an interactive dashboard. The source is preserved as academic coursework rather than marketed as a production-ready tracking or road-safety product.

## Featured project — Urban Data Logger

[![Cropped original dashboard screenshot showing mobility analytics metrics](04-Urban-Mobility-Analytics/assets/dashboard-metrics.jpg)](04-Urban-Mobility-Analytics/README.md)

The final iteration records smartphone **GPS and device-motion readings**, combines recorded journeys with **Open-Meteo weather observations**, and analyses session-level movement patterns. It presents distance, speed and data-quality summaries, event flags and a route-aware dashboard.

The analysis runs in the **browser** (`analysis.ts`) and reads/writes datasets through **Firebase Realtime Database**. It is *not* a separately deployed cloud function. The event thresholds, risk scores and driving-style indicators are illustrative heuristics, not validated safety assessments.

[**Explore the final implementation**](04-Urban-Mobility-Analytics/README.md) · [**View the analysis engine**](04-Urban-Mobility-Analytics/app/src/analysis.ts) · [**View the dashboard**](04-Urban-Mobility-Analytics/app/src/Dashboard.vue)

## Coursework

| Assignment | Focus | Evidence |
|---|---|---|
| [**01 — Copenhagen smart-city case study**](01-Smart-City-Case-Study/README.md) | Urban sustainability, mobility, energy and citizen engagement | 12-page Group 9 report, nine-slide presentation, urban-initiative analysis and open-data review |
| [**02 — Mobile sensor collection**](02-Sensor-Data-Collection/README.md) | Browser Geolocation and DeviceMotion APIs, live charts, map and CSV export | Submitted Vue application and system diagram |
| [**03 — Cloud data ingestion**](03-Cloud-Data-Ingestion/README.md) | Firebase streaming, session grouping and weather ingestion | Submitted application and two architectural diagrams |
| [**04 — Urban mobility analytics**](04-Urban-Mobility-Analytics/README.md) | Movement segmentation, weather fusion, heuristic events, dashboard and daily summaries | Final submitted Vue application and selected original visual evidence |

## From sensing to interpretation

```mermaid
flowchart LR
    S[Smartphone sensors] --> L[Vue logger]
    W[Open-Meteo observations] --> L
    L --> F[(Firebase Realtime Database)]
    F --> A[Browser-side analysis]
    A --> F
    F --> D[Vue dashboard]
```

The stages intentionally retain separate source snapshots, showing the technical evolution from **local-first collection** (Assignment 2) to **cloud-connected sensing** (Assignment 3) and **analytical interpretation** (Assignment 4). These are versions of one evolving project rather than four independently deployed systems.

## Engineering highlights

- **Sensor ingestion:** Geolocation and DeviceMotion readings with configurable sampling intervals and browser permission handling.
- **Data pipelines:** Structured sessions in Firebase Realtime Database, with timestamps and a parallel Open-Meteo weather feed.
- **Geospatial computation:** Haversine-based distance, GPS-derived movement segments and speed estimation.
- **Signal analysis:** Acceleration-based event flags, a one-axis jerk estimate, movement-state segmentation and simple quality heuristics.
- **Visualisation:** Leaflet route mapping, Chart.js graphs, session summaries and annotated event lists.
- **System evolution:** Progressive decomposition of a Vue application into logging, analytical and dashboard components.

## Technology

| Layer | Technologies |
|---|---|
| Application | Vue 3, TypeScript, Vite |
| Maps and charts | Leaflet, Chart.js |
| Device signals | Geolocation API, DeviceMotion API |
| External context | Open-Meteo REST API |
| Data storage | Firebase Realtime Database |
| Build | Node.js, npm |

## Exploring the code

Each programming assignment retains its submitted `package.json`, lockfile, configuration and relevant `src/` implementation. Open the appropriate assignment folder and run `npm ci` followed by `npm run dev` in a compatible Node.js environment.

**Assignment 2** works locally without a cloud backend, subject to browser sensor permissions. **Assignments 3 and 4** require a separately configured Firebase project and appropriate database security rules; see [deployment and data-safety notes](SECURITY.md). Browser location and motion sensing may require HTTPS, a compatible device and explicit permission.

The code has not been independently rebuilt or end-to-end tested as part of this archive. No currently hosted demo or live data service is implied.

## Provenance and public data boundaries

The original coursework includes private journey recordings, identifiers and Firebase configuration. Those datasets and project details **are not published here**. The two connected-app snapshots use environment-based Firebase configuration in place of the original project values; the functional coursework logic is otherwise retained. Dashboard imagery has been selected or cropped to avoid exposing precise journeys.

The Copenhagen report and presentation are **collaborative Group 9 artefacts**, with all six contributors credited. The report retains its original academic declaration. The slide deck is a compressed public-display copy with two disclosed cover-page corrections. Publication of either artefact is subject to confirmation of collaborators' permission and applicable rights to third-party imagery. Other full academic submissions and raw sensor exports remain private pending a complete location-data review.

[**Read provenance, attribution and preservation details**](PROVENANCE.md) · [**Review security and privacy considerations**](SECURITY.md)

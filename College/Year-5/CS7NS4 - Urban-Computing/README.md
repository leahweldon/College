<sub>[← Year 5](../README.md) · [All years](../../../README.md)</sub>

# CS7NS4 · Urban Computing

**Trinity College Dublin · Year 5 · 2025–26**  

**Vue 3 · TypeScript · Firebase · Geospatial Analytics · Mobile Sensing · Data Visualisation**

Exploring how data can be collected, integrated and analysed to better understand urban environments.

This module covers four assignments for **CS7NS4 Urban Computing**, progressing from the investigation of smart-city systems to the development of a browser-based urban sensing and mobility analytics application.

The central engineering project, **Urban Data Logger**, evolves across three assignments: capturing smartphone sensor readings, integrating weather and cloud storage, and developing an interactive analytics dashboard.

**[Try the live demo](https://leahweldon.github.io/urban-data-logger/)** · **[Standalone repository](https://github.com/leahweldon/urban-data-logger)**, with tests, CI and a browser-only demo mode

---

## Featured project: Urban Data Logger

[![Urban Data Logger — Mobility Analytics Dashboard](04-Urban-Mobility-Analytics/assets/dashboard-metrics.jpg)](04-Urban-Mobility-Analytics/README.md)

### From raw smartphone signals to interpretable mobility data

Urban Data Logger is a mobile-oriented web application for collecting, storing and exploring movement data.

Built using **Vue 3 and TypeScript**, it combines smartphone geolocation and motion sensors with external weather observations, Firebase Realtime Database and browser-based analytics.

The final iteration transforms individual sensor readings into session-level statistics, annotated movement events, visualisations and summary insights.

### Key features

| Area | Implementation |
|---|---|
| **Mobile sensing** | GPS and accelerometer readings collected through browser APIs |
| **Live visualisation** | Sensor charts, location mapping and recent-reading displays |
| **Session management** | Timestamped measurements grouped into recording sessions |
| **Cloud integration** | Firebase Realtime Database for sensor, weather and analysis data |
| **Weather context** | Open-Meteo observations incorporated into recorded journeys |
| **Geospatial analysis** | Haversine distance calculations, speed statistics and movement segmentation |
| **Event detection** | Threshold-based speed, acceleration and sudden-slowdown flags |
| **Mobility dashboard** | Interactive charts, route visualisation, session summaries and event lists |
| **Data export** | CSV export for recorded sensor measurements |

The analytics use explicit rules and thresholds to explore movement patterns; the risk and driving-style indicators are rule-based heuristics rather than validated safety measures.

**[Live demo](https://leahweldon.github.io/urban-data-logger/)** · **[Standalone repository](https://github.com/leahweldon/urban-data-logger)** · **[Explore the final application](04-Urban-Mobility-Analytics/README.md)** · **[View the analysis engine](04-Urban-Mobility-Analytics/app/src/analysis.ts)** · **[View the dashboard implementation](04-Urban-Mobility-Analytics/app/src/Dashboard.vue)**

---

## Coursework

The four assignments combine urban computing research with practical data engineering and application development.

| Assignment | Focus | Deliverables |
|---|---|---|
| **[01 — Copenhagen Smart-City Case Study](01-Smart-City-Case-Study/README.md)** | Urban sustainability, connected infrastructure and open data | Collaborative research report and presentation |
| **[02 — Sensor Data Collection](02-Sensor-Data-Collection/README.md)** | Smartphone sensing, live visualisation and local data export | Vue application, sensor schema and architecture diagram |
| **[03 — Cloud Data Ingestion](03-Cloud-Data-Ingestion/README.md)** | Real-time database integration, session storage and weather observations | Firebase-connected application and data-flow diagrams |
| **[04 — Urban Mobility Analytics](04-Urban-Mobility-Analytics/README.md)** | Geospatial computation, event detection and interactive dashboards | Final application, analysis engine and visual evidence |

### Assignment 01 · Copenhagen smart-city case study

An investigation of Copenhagen's smart-city initiatives, examining the relationship between urban infrastructure, sustainability, data collection and public services.

The collaborative study considers initiatives in urban mobility, energy, waste management, connected infrastructure and climate resilience, alongside the availability and applications of open urban data.

**Deliverables:**

- [Group 9 research report (12 pages)](01-Smart-City-Case-Study/Copenhagen-Smart-City-Case-Study-Group-9.pdf)
- [Group 9 presentation (9 slides)](01-Smart-City-Case-Study/Copenhagen-Smart-City-Presentation-Group-9.pdf)
- [Research overview and attribution](01-Smart-City-Case-Study/README.md)

This was a six-person group project; all contributors are credited in the assignment folder.

### Assignment 02 · Mobile sensor data collection

The first Urban Data Logger implementation establishes a browser-based sensor acquisition and visualisation workflow.

Using the **Geolocation** and **DeviceMotion** APIs, the application captures location and motion readings, displays live measurements and exports collected data as CSV.

![Mobile sensor collection architecture](02-Sensor-Data-Collection/assets/data-flow.png)

**Technical focus:** Browser permissions, sampling intervals, asynchronous sensor events, data structures, charts, mapping and local export.

[Explore Assignment 02](02-Sensor-Data-Collection/README.md) · [Review the data schema](02-Sensor-Data-Collection/DATA-SCHEMA.md)

### Assignment 03 · Cloud data ingestion

The second implementation extends the data logger with **Firebase Realtime Database**, allowing sensor readings to be organised and persisted as recording sessions.

An additional integration retrieves current weather observations from **Open-Meteo**, creating a complementary environmental dataset for subsequent analysis.

| Sensor data pipeline | Weather data pipeline |
|:---:|:---:|
| ![Sensor data ingestion](03-Cloud-Data-Ingestion/assets/sensor-upload.png) | ![Weather data ingestion](03-Cloud-Data-Ingestion/assets/weather-upload.png) |

**Technical focus:** Cloud persistence, asynchronous requests, structured session storage, API integration and timestamped data ingestion.

[Explore Assignment 03](03-Cloud-Data-Ingestion/README.md)

### Assignment 04 · Urban mobility analytics

The final implementation introduces an analytical layer and interactive dashboard.

It processes stored sessions to calculate distance and speed statistics, classify movement periods, identify threshold-based events and incorporate nearby weather observations.

| Component | Responsibility |
|---|---|
| [`LoggerView.vue`](04-Urban-Mobility-Analytics/app/src/LoggerView.vue) | Sensor collection, weather retrieval and session recording |
| [`analysis.ts`](04-Urban-Mobility-Analytics/app/src/analysis.ts) | Movement calculations, event classification and session summaries |
| [`Dashboard.vue`](04-Urban-Mobility-Analytics/app/src/Dashboard.vue) | Charts, route mapping, event lists and mobility insights |
| [`firebase.ts`](04-Urban-Mobility-Analytics/app/src/firebase.ts) | Firebase client initialization and database connection |

The analysis runs **client-side in the browser**, and the computed results are written back to Firebase.

[![Urban mobility event list](04-Urban-Mobility-Analytics/assets/event-list.png)](04-Urban-Mobility-Analytics/README.md)

[Explore the final implementation](04-Urban-Mobility-Analytics/README.md)

---

## System architecture

The progression from sensor acquisition to analytics can be represented as:

```mermaid
flowchart LR
    A[Smartphone Sensors] --> B[Vue Data Logger]
    W[Open-Meteo API] --> B
    B --> C[(Firebase Realtime Database)]
    C --> D[Browser-Based Analysis]
    D --> C
    C --> E[Interactive Dashboard]
```

The application evolved through three implementation stages:

1. **Collect:** Acquire and visualise live mobile sensor measurements.
2. **Integrate:** Store structured sessions alongside external weather observations.
3. **Analyse:** Process stored sessions and present mobility insights through an interactive dashboard.

Each assignment folder holds the version of the app submitted at that stage.

---

## Engineering highlights

### Sensor acquisition and data modelling

- Browser-based GPS and device-motion acquisition.
- Timestamped measurements with accuracy and movement information.
- Configurable sampling and permission handling.
- Structured recording sessions and CSV export.

### Cloud and external data integration

- Firebase Realtime Database integration.
- Asynchronous sensor-data persistence and retrieval.
- Weather observations obtained through Open-Meteo.
- Session-oriented data organisation and summary storage.

### Geospatial and motion analysis

- Haversine-based distance calculations.
- Average and maximum speed statistics.
- Movement-state and session segmentation.
- Acceleration-derived event detection and one-axis jerk estimation.
- Timestamp-based association of weather and movement observations.

### Data visualisation

- Leaflet-based interactive maps.
- Chart.js graphs and sensor visualisations.
- Session statistics and daily summaries.
- Annotated event records and heuristic movement indicators.

---

## Technology stack

| Category | Technologies |
|---|---|
| **Frontend** | Vue 3, TypeScript, Vite |
| **Mapping** | Leaflet |
| **Visualisation** | Chart.js |
| **Device APIs** | Geolocation API, DeviceMotion API |
| **Cloud Database** | Firebase Realtime Database |
| **External Data** | Open-Meteo REST API |
| **Development** | Node.js, npm, Git |

---

## Repository structure

```text
CS7NS4 - Urban-Computing/
│
├── README.md
├── PROVENANCE.md
├── SECURITY.md
│
├── 01-Smart-City-Case-Study/
│   ├── README.md
│   ├── Copenhagen-Smart-City-Case-Study-Group-9.pdf
│   └── Copenhagen-Smart-City-Presentation-Group-9.pdf
│
├── 02-Sensor-Data-Collection/
│   ├── README.md
│   ├── DATA-SCHEMA.md
│   ├── app/
│   └── assets/
│
├── 03-Cloud-Data-Ingestion/
│   ├── README.md
│   ├── app/
│   └── assets/
│
└── 04-Urban-Mobility-Analytics/
    ├── README.md
    ├── app/
    └── assets/
```

Each programming assignment contains its own version of the application, with its own dependencies, source code and documentation.

---

## Running the applications

The source for each programming assignment is located in its respective `app/` directory.

For example, to inspect Assignment 2:

```bash
cd 02-Sensor-Data-Collection/app
npm ci
npm run dev
```

Assignments 3 and 4 additionally require Firebase configuration:

```bash
cd 04-Urban-Mobility-Analytics/app
npm ci
cp .env.example .env.local
```

Configure `.env.local` for an isolated Firebase project before starting the development server with `npm run dev`.

**Notes:**

- Browser sensor access depends on device capabilities, permissions and secure-context requirements.
- Firebase-connected functionality requires appropriate database configuration and security rules.

See [Security and privacy](SECURITY.md) for how location data is handled.

---

## Academic context

**Module:** CS7NS4 · Urban Computing  
**Institution:** Trinity College Dublin  
**Programme:** Integrated Master's in Computer Science  
**Academic Year:** 2025–2026  
**Level:** Year 5

The coursework brings together urban systems research, mobile application development, cloud data integration and geospatial analysis.

Assignment 1 is collaborative research, with all six contributors credited in its accompanying documentation. Assignments 2–4 are individual programming submissions developed over the semester.

Original location data, device identifiers and Firebase configuration are not included.

For further details, see:

- [Provenance and attribution](PROVENANCE.md)
- [Security and privacy](SECURITY.md)

---

<sub>[← Back to Year 5](../README.md) · [All years](../../../README.md)</sub>

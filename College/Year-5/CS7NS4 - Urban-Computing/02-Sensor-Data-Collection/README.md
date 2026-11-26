<sub>[← CS7NS4 · Urban Computing](../README.md) · [Year 5](../../README.md)</sub>

# Assignment 2 · Collecting urban sensor data in the browser

**CS7NS4 · Urban Computing · Trinity College Dublin · Year 5 · October 2025**
**Vue · TypeScript · Vite · Leaflet · Chart.js**

The first version of **Urban Data Logger**, a web app that records GPS position and motion from a phone's browser APIs. It shows a live Leaflet map, sensor charts and a table of recent readings, and exports each session as a CSV file. In this version the data is held in the browser during capture; cloud upload comes in [Assignment 3](../03-Cloud-Data-Ingestion/README.md).

![Data flow: device sensors to in-memory collection and CSV export](assets/data-flow.png)

## Code

| File | Role |
|---|---|
| [`src/App.vue`](app/src/App.vue) | Sensor permissions, sampling, live map and charts, and CSV export |
| [`src/main.ts`](app/src/main.ts) | Vue entry point |
| [`package.json`](app/package.json) | Vite, Vue, Leaflet and Chart.js dependencies |

The [CSV schema](DATA-SCHEMA.md) covers timestamps, location and accuracy, speed, accelerometer readings, a pseudonymous device ID and optional notes. My submitted report describes a 20-minute recording session that captured 768 GPS and 5,546 motion readings.

## Running it

```bash
cd app
npm ci
npm run dev
```

Open the address Vite prints. On a phone, location and motion access need browser permission and a secure (HTTPS or local) connection; a desktop browser may not have all the sensors.

## Privacy

The recorded journeys aren't included: GPS paths, timestamps and device IDs can identify a person even without a name. The repository has the app and the data schema, not the route. See the [security notes](../SECURITY.md).

---

<sub>[← Back to Urban Computing](../README.md) · [Year 5](../../README.md)</sub>

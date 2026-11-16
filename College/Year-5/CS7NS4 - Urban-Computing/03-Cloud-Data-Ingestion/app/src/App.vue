<script setup lang="ts">
import Chart from 'chart.js/auto';
import type { Circle, Map as LMap, Marker, Polyline } from 'leaflet';
import L from 'leaflet';
import { computed, onBeforeUnmount, onMounted, ref } from 'vue';

import { ref as dbRef, push, serverTimestamp } from 'firebase/database';
import { db } from './firebase';

/* ---------- small helpers ---------- */
const now = () => Date.now();
const toIso = (ms: number) => new Date(ms).toISOString();
const num = (v: number | null | undefined, d = 6) =>
  v == null || Number.isNaN(Number(v)) ? '' : Number(v).toFixed(d);
const accOK = (acc: string) => (acc === '' ? '' : Number(acc) <= 50 ? 1 : 0);
const sanitize = (s: string) => (s || '').replace(/,/g, ' '); // keep CSV cells clean

/* ---------- reactive state ---------- */
const statusText = ref('Idle.');
const sensorsEnabled = ref(false);
const motionAllowed  = ref(false);
const recording      = ref(false);

/* optional labels */
const userId = ref('');
const mode   = ref('');
const env    = ref('');
const notes  = ref('');

/* sampling (editable in UI) */
const gpsMs    = ref(500); // default 2 Hz
const motionMs = ref(80);  // default ~12.5 Hz
function clampRates() {
  gpsMs.value    = Math.max(200,  Math.min(5000, Math.round(gpsMs.value)));
  motionMs.value = Math.max(20,   Math.min(1000, Math.round(motionMs.value)));
}

/* CSV buffer + counters */
const rows = ref<string[]>([]);
const totalRows   = computed(() => Math.max(0, rows.value.filter(l => !l.startsWith('#')).length - 1));
const gpsCount    = ref(0);
const motionCount = ref(0);
const uploadEnabled = ref(true); // cloud upload on/off from the UI
const lastGps = ref<{ lat: number; lon: number } | null>(null);
const lastWeather = ref<{ ts: number; temp_c: number | null; wind_mps: number | null } | null>(null);

/* watchers / listeners */
let gpsWatchId: number | null = null;
let onMotionRef: ((e: DeviceMotionEvent) => void) | null = null;
let lastMotionWrite = 0;
let sessionId = ''; // session id used for grouping rows in Firebase
let weatherTimer: ReturnType<typeof setInterval> | null = null;

/* ---------- device id (local, pseudonymous) ---------- */
function deviceId(): string {
  const k = 'uc_device_id';
  let id = localStorage.getItem(k);
  if (!id) {
    id = ([1e7] as unknown as string + -1e3 + -4e3 + -8e3 + -1e11).replace(
      /[018]/g,
      (c) =>
        (
          Number(c) ^
          (crypto.getRandomValues(new Uint8Array(1))[0] & (15 >> (Number(c) / 4)))
        ).toString(16)
    );
    localStorage.setItem(k, id);
  }
  return id;
}

/* ---------- map (Leaflet) ---------- */
let map: LMap | null = null;
let trail: Polyline | null = null;
let posMarker: Marker | null = null;
let accCircle: Circle | null = null;
const path: [number, number][] = [];

function accent() {
  return getComputedStyle(document.documentElement).getPropertyValue('--accent') || '#ec4899';
}
function initMap() {
  if (map) return;
  map = L.map('map', { zoomControl: true });
  L.tileLayer('https://{s}.basemaps.cartocdn.com/dark_all/{z}/{x}/{y}{r}.png', {
    attribution: '© OpenStreetMap, © CARTO'
  }).addTo(map);
  map.setView([20, 0], 2); // world view visible immediately
  trail = L.polyline([], { color: accent(), weight: 4 }).addTo(map);
}
function updateMap(lat: number, lon: number, acc: number) {
  initMap();
  const ll: [number, number] = [lat, lon];
  if (!posMarker) {
    posMarker = L.marker(ll).addTo(map!);
    accCircle = L.circle(ll, {
      radius: acc || 0,
      color: accent(),
      fillColor: '#2b1a30',
      fillOpacity: 0.35,
      weight: 1
    }).addTo(map!);
  } else {
    posMarker.setLatLng(ll);
    accCircle!.setLatLng(ll);
    accCircle!.setRadius(acc || 0);
  }
  map!.setView(ll, 16);
  path.push(ll);
  trail!.setLatLngs(path as any);
}
function centerOnce() {
  if (!('geolocation' in navigator)) { statusText.value = 'Geolocation not supported.'; return; }
  navigator.geolocation.getCurrentPosition(
    (pos) => {
      const c = pos.coords || {};
      updateMap(Number(c.latitude), Number(c.longitude), Number(c.accuracy || 0));
      statusText.value = 'GPS fix acquired — map centered.';
    },
    (err) => statusText.value = 'Waiting for GPS… ' + err.message,
    { enableHighAccuracy: true, timeout: 12000, maximumAge: 0 }
  );
}

/* ---------- charts (Chart.js) ---------- */
Chart.defaults.color = '#f3f4f6';
Chart.defaults.borderColor = '#3b3b4e';
let speedChart: Chart | null = null;
let accChart:   Chart | null = null;
const tLab: string[] = [];
const speeds: (number | null)[] = [];
const accMag: (number | null)[] = [];
const tfmt = (t: number) => new Date(t).toLocaleTimeString([], { hour12: false, minute: '2-digit', second: '2-digit' });

function initCharts() {
  const a  = accent();
  const a2 = getComputedStyle(document.documentElement).getPropertyValue('--accent2') || '#f59e0b';
  speedChart = new Chart(document.getElementById('speedChart') as HTMLCanvasElement, {
    type: 'line',
    data: { labels: tLab, datasets: [{ label: 'speed m/s', data: speeds, borderColor: a, tension: .25 }] },
    options: { animation: false, responsive: true, scales: { y: { beginAtZero: true } } }
  });
  accChart = new Chart(document.getElementById('accChart') as HTMLCanvasElement, {
    type: 'line',
    data: { labels: tLab, datasets: [{ label: '|a|', data: accMag, borderColor: a2, tension: .25 }] },
    options: { animation: false, responsive: true, scales: { y: { beginAtZero: true } } }
  });
}
function pushSpeed(t: number, v: number | null) {
  tLab.push(tfmt(t));
  speeds.push(v);
  if (tLab.length > 180) { tLab.shift(); speeds.shift(); accMag.shift(); }
  speedChart!.update();
}
function pushAcc(t: number, ax: number | null, ay: number | null, az: number | null) {
  const m = ax == null || ay == null || az == null ? null : Math.sqrt(ax * ax + ay * ay + az * az);
  accMag.push(m);
  accChart!.update();
}

/* ---------- CSV helpers ---------- */
function header() {
  return 'ts,ts_iso,device_id,user_id,session_id,mode_label,environment,notes,lat,lon,accuracy_m,speed_mps,heading_deg,ax,ay,az,axg,ayg,azg,acc_ok\n';
}
function addMeta() {
  rows.value.push(
    `# app_version=vue-1.2.0\n` +
    `# user_agent=${navigator.userAgent}\n` +
    `# gps_period_ms=${gpsMs.value}\n` +
    `# motion_period_ms=${motionMs.value}\n` +
    `# created_at=${new Date().toISOString()}\n`
  );
}

function appendRow(o: Record<string, string | number>) {
  //Cloud payload with server-side timestamp (to resist client clock skew)
  const payload = { ...o, ts_server: serverTimestamp() as any };

  //Upload to Firebase (grouped by session) if upload is enabled and we have a session
  if (uploadEnabled.value && sessionId) {
    try {
      // write under /urbanData/{sessionId}/<autoKey>
      push(dbRef(db, `urbanData/${sessionId}`), payload);
    } catch (e) {
      console.error('Firebase upload failed:', e);
    }
  }

  //Always append to local CSV too
  rows.value.push([
    o.ts ?? '', o.ts_iso ?? '', o.device_id ?? '', o.user_id ?? '', o.session_id ?? '',
    o.mode_label ?? '', o.environment ?? '', sanitize(String(o.notes ?? '')),
    o.lat ?? '', o.lon ?? '', o.accuracy_m ?? '', o.speed_mps ?? '', o.heading_deg ?? '',
    o.ax ?? '', o.ay ?? '', o.az ?? '', o.axg ?? '', o.ayg ?? '', o.azg ?? '', o.acc_ok ?? ''
  ].join(',') + '\n');
}

/* ---------- open data: weather (Open-Meteo) ---------- */
async function fetchWeatherOnce() {
  try {
    let coords = lastGps.value;
    if (!coords && 'geolocation' in navigator) {
      await new Promise<void>((resolve) => {
        navigator.geolocation.getCurrentPosition(
          (p) => { coords = { lat: p.coords.latitude, lon: p.coords.longitude }; resolve(); },
          ()   => resolve(),
          { enableHighAccuracy: true, timeout: 8000 }
        );
      });
    }
    const { lat, lon } = coords ?? { lat: 53.35, lon: -6.26 }; // fallback to Dublin

    const url =
      `https://api.open-meteo.com/v1/forecast?latitude=${lat}&longitude=${lon}` +
      `&current=temperature_2m,wind_speed_10m,relative_humidity_2m`;

    const res = await fetch(url);
    const data = await res.json();
    const c = data?.current;
    if (!c) return;

    lastWeather.value = {
      ts: Date.now(),
      temp_c: typeof c.temperature_2m === 'number' ? c.temperature_2m : null,
      wind_mps: typeof c.wind_speed_10m === 'number' ? c.wind_speed_10m : null
    };

    // push to Firebase
    const record = {
      ts: Date.now(),
      lat, lon,
      temp_c: c.temperature_2m ?? null,
      wind_mps: c.wind_speed_10m ?? null,
      humidity: c.relative_humidity_2m ?? null,
      source: 'open-meteo'
    };

    if (uploadEnabled.value) {
      await push(dbRef(db, 'openData/weather'), record);
    }
  } catch (e) {
    console.error('Weather fetch failed:', e);
  }
}



/* ---------- live table (latest 50) ---------- */
const tableCols = ['ts_iso','lat','lon','accuracy_m','speed_mps','heading_deg','ax','ay','az','axg','ayg','azg','acc_ok'];
const latestRows = computed(() => {
  const data = rows.value.filter(l => !l.startsWith('#'));
  if (data.length <= 1) return [];
  const arr = data.slice(-Math.min(51, data.length)); // header + last 50
  const head = arr[0].split(',');
  const out: any[] = [];
  for (let i = 1; i < arr.length; i++) {
    const c = arr[i].split(',');
    const rec: Record<string, string> = {};
    head.forEach((h, idx) => rec[h] = c[idx] ?? '');
    out.push(rec);
  }
  return out;
});

/* ---------- controls ---------- */
async function onEnable() {
  if (sensorsEnabled.value) return;

  // Motion permission (iOS Safari)
  try {
    // @ts-ignore
    if (typeof DeviceMotionEvent !== 'undefined' && typeof DeviceMotionEvent.requestPermission === 'function') {
      // @ts-ignore
      const res = await DeviceMotionEvent.requestPermission();
      motionAllowed.value = (res === 'granted');
    } else {
      motionAllowed.value = true;
    }
  } catch {
    motionAllowed.value = false;
  }

  // One-shot location to surface the permission prompt
  if ('geolocation' in navigator) {
    await new Promise<void>((resolve) => {
      navigator.geolocation.getCurrentPosition(() => resolve(), () => resolve(), { enableHighAccuracy: true, timeout: 8000, maximumAge: 0 });
    });
  }

  sensorsEnabled.value = true;
  statusText.value = 'Sensors enabled. Press Start logging.';
  centerOnce(); // show map center immediately
}

function onStart() {
  if (!sensorsEnabled.value || recording.value) return;
  clampRates();

  const devId = deviceId();
  sessionId = 'sess-' + now();

  rows.value = [];
  addMeta();
  rows.value.push(header());

  recording.value  = true;
  lastMotionWrite  = 0;
  gpsCount.value   = 0;
  motionCount.value= 0;

  statusText.value = `Recording… GPS ${gpsMs.value}ms, Motion ${motionMs.value}ms. Waiting for GPS fix…`;

  // Motion stream
  if (motionAllowed.value) {
    onMotionRef = (ev: DeviceMotionEvent) => {
      if (!recording.value) return;
      const t = now();
      if (t - lastMotionWrite < motionMs.value) return;
      lastMotionWrite = t;

      const a = ev.acceleration ?? null;
      const g = ev.accelerationIncludingGravity ?? null;

      const ax  = a?.x ?? null;
      const ay  = a?.y ?? null;
      const az  = a?.z ?? null;
      const axg = g?.x ?? null;
      const ayg = g?.y ?? null;
      const azg = g?.z ?? null;

      appendRow({
        type: 'motion',
        ts: t, ts_iso: toIso(t),
        device_id: devId, user_id: userId.value || '', session_id: sessionId,
        mode_label: mode.value || '', environment: env.value || '', notes: notes.value || '',
        lat: '', lon: '', accuracy_m: '', speed_mps: '', heading_deg: '',
        ax: num(ax), ay: num(ay), az: num(az), axg: num(axg), ayg: num(ayg), azg: num(azg),
        acc_ok: ''
      });
      pushAcc(t, ax, ay, az);
      motionCount.value++;
      statusText.value = `Recording… rows: ${totalRows.value} | GPS ${gpsCount.value} • Motion ${motionCount.value}`;
    };
    window.addEventListener('devicemotion', onMotionRef as any, { passive: true });
  } else {
    statusText.value = `Recording (GPS-only)… rows: ${totalRows.value}`;
  }

  // GPS stream
  initMap();
  let lastGPS = 0;
  gpsWatchId = navigator.geolocation.watchPosition(
    (pos) => {
      if (!recording.value) return;
      const t = now();
      if (t - lastGPS < gpsMs.value) return;
      lastGPS = t;

      const c   = pos.coords || {};
      const lat = num(c.latitude);
      const lon = num(c.longitude);
      const acc = num(c.accuracy);
      const spd = num(c.speed);
      const hdg = num(c.heading);

      appendRow({
        type: 'gps',
        ts: t, ts_iso: toIso(t),
        device_id: devId, user_id: userId.value || '', session_id: sessionId,
        mode_label: mode.value || '', environment: env.value || '', notes: notes.value || '',
        lat, lon, accuracy_m: acc, speed_mps: spd, heading_deg: hdg,
        ax: '', ay: '', az: '', axg: '', ayg: '', azg: '',
        acc_ok: accOK(acc)
      });

      if (lat !== '' && lon !== '') {
      const latNum = Number(lat);
      const lonNum = Number(lon);
      if (!Number.isNaN(latNum) && !Number.isNaN(lonNum)) {
      lastGps.value = { lat: latNum, lon: lonNum };
      updateMap(latNum, lonNum, Number(acc || 0));
      pushSpeed(t, spd === '' ? null : Number(spd));
      }
    }
      gpsCount.value++;
      statusText.value = `Recording… rows: ${totalRows.value} | GPS ${gpsCount.value} • Motion ${motionCount.value}`;
    },
    (err) => statusText.value = 'GPS error: ' + err.message,
    { enableHighAccuracy: true, maximumAge: 0, timeout: 15000 }
  );

  // Fallback center if the first fix is slow
  setTimeout(() => { if (recording.value && path.length === 0) centerOnce(); }, 5000);
}

function onStop() {
  if (!recording.value) return;
  recording.value = false;

  if (gpsWatchId !== null) {
    navigator.geolocation.clearWatch(gpsWatchId);
    gpsWatchId = null;
  }
  if (onMotionRef) {
    window.removeEventListener('devicemotion', onMotionRef as any);
    onMotionRef = null;
  }

  statusText.value = `Stopped. Total rows: ${totalRows.value}. Ready to download.`;
}

function onClear() {
  if (recording.value) onStop();
  rows.value = [];
  tLab.length = 0; speeds.length = 0; accMag.length = 0;
  speedChart!.update(); accChart!.update();

  if (trail) trail.setLatLngs([]);
  if (posMarker) posMarker?.remove(), posMarker = null;
  if (accCircle) accCircle?.remove(), accCircle = null;
  path.length = 0;

  gpsCount.value = 0; motionCount.value = 0;
  statusText.value = 'Cleared. Sensors are enabled — press Start logging.';
}

/* export + quick peek */
function onDownload() {
  const stamp = new Date().toISOString().replace(/[:.]/g, '-');
  const uid   = (userId.value || 'anon').replace(/[^a-z0-9_-]/gi, '');
  const m     = (mode.value   || 'nomode').replace(/[^a-z0-9_-]/gi, '');
  const e     = (env.value    || 'noenv').replace(/[^a-z0-9_-]/gi, '');
  const name  = `urban_data_${uid}_${m}_${e}_${stamp}.csv`;

  const blob = new Blob(rows.value, { type: 'text/csv' });
  const a = document.createElement('a');
  a.href = URL.createObjectURL(blob);
  a.download = name;
  a.click();
}
function onPeek() {
  const last = rows.value.filter(l => !l.startsWith('#')).slice(-6);
  alert(last.join(''));
}

/* lifecycle */
onMounted(() => {
  initMap();
  initCharts();

  // Task 2 — Open-Meteo weather
  fetchWeatherOnce();                                // run immediately
  weatherTimer = setInterval(fetchWeatherOnce, 120000); // then every 2 minutes
});

onBeforeUnmount(() => {
  onStop();
  if (weatherTimer) clearInterval(weatherTimer); // stop the weather timer
});

/* surface unexpected runtime errors in the UI */
window.addEventListener('error',            (e)    => statusText.value = 'JS error: ' + e.message);
window.addEventListener('unhandledrejection', (e:any) => statusText.value = 'Promise error: ' + (e.reason?.message || e.reason));
</script>

<template>
  <div class="wrap">
    <header>
      <h1>Urban Data Logger</h1>
      <p>Enable → Start → Stop → Download. Open on iPhone (Safari, HTTPS) to log sensors.</p>
    </header>

    <!-- Controls & counters -->
    <section class="card">
      <div class="row">
        <button class="btn btn-prim" :class="{ 'btn-ok': sensorsEnabled }" :disabled="sensorsEnabled" @click="onEnable">
          {{ sensorsEnabled ? 'Sensors enabled ✓' : 'Enable sensors' }}
        </button>
        <button class="btn btn-sec"  :disabled="!sensorsEnabled || recording" @click="onStart">Start logging</button>
        <button class="btn btn-stop" :disabled="!recording" @click="onStop">Stop</button>
        <button class="btn btn-sec"  @click="onClear">Clear</button>
        <button class="btn btn-prim" :disabled="recording || totalRows===0" @click="onDownload">Download CSV</button>
        <button class="btn btn-sec"  :disabled="totalRows===0" @click="onPeek">Peek 5 rows</button>

        <label class="row" style="margin-left:10px;">
          <input type="checkbox" v-model="uploadEnabled" />
          <span>Upload to Firebase</span>
        </label>

        <span class="badge" style="margin-left:auto; background:#1f2937; padding:6px 10px; border-radius:999px;">
          rows: <strong>{{ totalRows }}</strong> • GPS: <strong>{{ gpsCount }}</strong> • Motion: <strong>{{ motionCount }}</strong>
        </span>
      </div>

      <!-- sampling controls -->
      <div class="cols" style="margin-top:12px;">
        <label>
          <span>GPS sample period (ms)</span>
          <input class="input" type="number" v-model.number="gpsMs" @change="clampRates" min="200" step="50" />
        </label>
        <label>
          <span>Motion sample period (ms)</span>
          <input class="input" type="number" v-model.number="motionMs" @change="clampRates" min="20" step="10" />
        </label>
      </div>
    </section>

    <!-- Session labels -->
    <section class="card">
      <h3 class="foot">Session (optional)</h3>
      <div class="cols">
        <label><span>User ID</span><input class="input" v-model="userId" placeholder="e.g. leah01" /></label>
        <label><span>Mode</span>
          <select class="input" v-model="mode">
            <option value="">(blank)</option>
            <option value="stationary">stationary</option>
            <option value="walking">walking</option>
            <option value="vehicle">vehicle</option>
            <option value="other">other</option>
          </select>
        </label>
      </div>
      <div class="cols" style="margin-top:10px;">
        <label><span>Environment</span>
          <select class="input" v-model="env">
            <option value="">(blank)</option>
            <option value="outdoor">outdoor</option>
            <option value="indoor">indoor</option>
          </select>
        </label>
        <label><span>Notes</span><input class="input" v-model="notes" placeholder="route, weather, phone in hand/pocket, time of day…" /></label>
      </div>
    </section>

    <!-- Map -->
    <section class="card">
      <h3 class="foot">Live map</h3>
      <div id="map" class="rounded-xl overflow-hidden"></div>
      <p class="foot" style="margin-top:6px;">Marker = current position; ring = GPS accuracy; polyline = trail.</p>
    </section>

    <!-- Charts -->
    <section class="card">
      <h3 class="foot">Live charts</h3>
      <div class="cols">
        <div>
          <canvas id="speedChart" height="160"></canvas>
          <p class="foot" style="margin-top:6px;">GPS speed (m/s) vs time</p>
        </div>
        <div>
          <canvas id="accChart" height="160"></canvas>
          <p class="foot" style="margin-top:6px;">Acceleration magnitude (|a|) vs time</p>
        </div>
      </div>
    </section>

    <!-- Open data: Latest weather -->
<section class="card" v-if="lastWeather">
  <h3 class="foot">Latest weather (Open-Meteo)</h3>
  <p class="foot">
    Temp: <strong>{{ lastWeather?.temp_c ?? '—' }} °C</strong>
    &nbsp; • &nbsp;
    Wind: <strong>{{ lastWeather?.wind_mps ?? '—' }} m/s</strong>
  </p>
</section>

    <!-- Live table -->
    <section class="card">
      <h3 class="foot">Latest rows (last 50)</h3>
      <div style="overflow:auto; max-height:260px;">
        <table style="width:100%; border-collapse:collapse; font-size:12px;">
          <thead>
            <tr>
              <th v-for="h in tableCols" :key="h" style="text-align:left; padding:6px; border-bottom:1px solid #2b2033; color:#f4c8e1">{{ h }}</th>
            </tr>
          </thead>
          <tbody>
            <tr v-for="(r,idx) in latestRows" :key="idx">
              <td v-for="h in tableCols" :key="h" style="padding:6px; border-bottom:1px solid #2b2033">{{ r[h] }}</td>
            </tr>
            <tr v-if="latestRows.length===0">
              <td :colspan="tableCols.length" style="padding:6px; color:#c7b9c9">No rows yet — press Start logging.</td>
            </tr>
          </tbody>
        </table>
      </div>
    </section>

    <!-- Status -->
    <section class="card">
      <h3 class="foot">Status</h3>
      <pre class="mono">{{ statusText }}</pre>
    </section>
  </div>
</template>

<style scoped>
.wrap{ max-width:1100px; margin:0 auto; padding:20px; }
.foot{ color:#f5cde6; font-size:12px; letter-spacing:.12em; text-transform:uppercase; margin:0 0 8px; }
.row{ display:flex; flex-wrap:wrap; gap:10px; align-items:center; }
.cols{ display:grid; grid-template-columns:1fr 1fr; gap:10px; }
@media (max-width:900px){ .cols{ grid-template-columns:1fr; } }
.badge{ font-size:12px; color:#f6f5f7; }
</style>

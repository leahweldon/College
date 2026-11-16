# Security and Privacy Considerations

This is **historical research coursework**, not a hardened multi-user application. Its principal input is potentially sensitive location and motion data.

## Data classification

A raw dataset may contain precise latitude/longitude, timestamps, device and session identifiers, optional user labels and movement patterns. Even if names are absent, this combination can identify people or reveal sensitive routines. For that reason, the original CSV files, route-bearing images, full demonstration video and project-specific backend values are excluded from this public archive.

## Firebase configuration and permissions

Assignments 3 and 4 use Firebase's **client-side web SDK**. The original project-specific web configuration has been replaced with `import.meta.env.VITE_FIREBASE_*` references. Copy `app/.env.example` to `app/.env.local` to provide a *separate* Firebase project for local experiments.

**Important:** Vite `VITE_` variables are embedded in the JavaScript bundle and are **not secrets**. The application requires **Firebase Authentication and restrictive Realtime Database Security Rules** (and, where appropriate, App Check) for meaningful access control. Never use unrestricted public read/write rules with personal journey data.

The archived coursework does not supply a ready-made authenticated multi-user security architecture. A safe production deployment would require redesigning database access policies, ownership checks, retention, consent and deletion processes. Simply changing the Firebase project ID does not make the historical application secure.

## Technical boundaries

- Modern browsers may block GPS and motion access without HTTPS and active permission.
- A cloud database is not needed for Assignment 2's local-only code path; it is required by Assignments 3 and 4.
- Assignment 4's analytics run in the **browser**, not within trusted server-side functions.
- The scoring rules are demonstration heuristics and should not be used for operational safety decisions.
- The app's original reports contain historical claims and observations; no independent re-test or security assessment has been carried out.

Do not connect the historical code to a real participant dataset or an existing production Firebase project without a full security and privacy review.

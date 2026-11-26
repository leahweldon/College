<sub>[← CS7NS4 · Urban Computing](README.md) · [Year 5](../README.md)</sub>

# Security and privacy

**CS7NS4 · Urban Computing · Urban Data Logger**

## Overview

Urban Data Logger collects location, motion and session data from a phone, so privacy and access control were part of its design.

## Sensitive data

The application may process the following categories of information:

| Data Category | Examples | Considerations |
|---|---|---|
| **Location** | Latitude, longitude, GPS accuracy | May reveal home, workplace and travel patterns |
| **Time** | Recording timestamps, session duration | Can connect location observations to identifiable activities |
| **Device and session metadata** | Device IDs, session identifiers | May enable linkage across multiple recordings |
| **Motion data** | Acceleration, speed, heading | May reveal movement characteristics |
| **User annotations** | Labels, notes and contextual information | May contain additional personal information |
| **Derived analytics** | Routes, event flags, daily summaries | May expose patterns not evident from individual readings |

Removing a person's name does not necessarily anonymise their movement data.

Location traces can remain identifying when combined with timestamps, repeated destinations or other contextual information.

## What's not in this repository

Anything that could reveal someone's movements is left out:

- Raw GPS and motion CSV recordings.
- Original participant and device identifiers.
- Unredacted personal route visualisations.
- Demonstration recordings containing identifiable journey data.
- Original Firebase project configuration values.
- The full reports, which contain backend and location details.

The diagrams and screenshots included don't show precise routes.

## Firebase configuration

Assignments 3 and 4 use Firebase Realtime Database through the Firebase JavaScript SDK.

The code reads its Firebase configuration from Vite environment variables, so no project values are stored in the source.

### Local configuration

From the relevant assignment's `app/` directory:

```bash
cp .env.example .env.local
```

Configure `.env.local` using a separate Firebase project intended for development.

The example file identifies the expected settings:

```dotenv
VITE_FIREBASE_API_KEY=
VITE_FIREBASE_AUTH_DOMAIN=
VITE_FIREBASE_DATABASE_URL=
VITE_FIREBASE_PROJECT_ID=
VITE_FIREBASE_STORAGE_BUCKET=
VITE_FIREBASE_MESSAGING_SENDER_ID=
VITE_FIREBASE_APP_ID=
```

The local environment file is excluded from version control.

### Configuration is not access control

Firebase web configuration values are not a substitute for authentication or authorisation.

Vite variables prefixed with `VITE_` are exposed in the compiled client application. They must not be used to store private service-account keys, administrator credentials or other secrets.

Access to Firebase data must be enforced using appropriate server-evaluated security controls.

For a real multi-user application, this would require:

- Firebase Authentication or an equivalent trusted identity mechanism.
- Restrictive Realtime Database Security Rules.
- Ownership-based read and write permissions.
- Validation of accepted data structures.
- Appropriate data retention and deletion controls.
- Consideration of Firebase App Check and abuse prevention.

## Developing locally

For inspection or experimentation:

1. Use an isolated development environment.
2. Install dependencies from the relevant assignment's lockfile.
3. Configure a separate Firebase project where required.
4. Establish appropriate database access rules before enabling connected operations.
5. Use synthetic or explicitly authorised test data.
6. Avoid collecting real participant journeys unless appropriate consent and data safeguards are in place.
7. Review locally generated CSV files and screenshots before sharing them.

Assignments 3 and 4 should not be connected to a personal or production Firebase database without reviewing the application's access-control assumptions.

## Browser permissions

The application relies on browser-provided access to geolocation and device-motion measurements.

Availability depends on:

- Device hardware and operating system.
- Browser support for the required APIs.
- Secure-context requirements, generally HTTPS or supported local development contexts.
- User permission and platform-specific motion-access controls.

Access to device sensors should be initiated with the user's knowledge and permission.

## What the analytics are for

The final version calculates mobility metrics and detects events using set thresholds, to show geospatial computation, data fusion and dashboard design. Its scores aren't meant as assessments of a driver, road safety or legal compliance.

## Before a real deployment

A public release would also need:

- Authentication and authorisation.
- Database security-rule validation.
- Consent and data minimisation.
- Retention and deletion policies.
- Error handling and input validation.
- Dependency and vulnerability review.
- Secure deployment configuration.
- Privacy and security testing.

See [PROVENANCE.md](PROVENANCE.md) for what's included and why.

---

<sub>[← Back to Urban Computing](README.md) · [Year 5](../README.md)</sub>

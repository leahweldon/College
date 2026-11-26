<sub>[← Assignment 2](README.md) · [CS7NS4 · Urban Computing](../README.md) · [Year 5](../../README.md)</sub>

# Recorded data schema

The CSV export starts with metadata comment rows, then a shared header for the GPS and motion samples. Recorded data isn't included, for privacy.

| Field(s) | Meaning |
|---|---|
| `ts`, `ts_iso` | Sample timestamp in epoch and ISO string form |
| `device_id`, `session_id` | Pseudonymous device and session keys |
| `user_id`, `mode_label`, `environment`, `notes` | Optional participant-entered context |
| `lat`, `lon`, `accuracy_m` | GPS coordinates and reported uncertainty |
| `speed_mps`, `heading_deg` | Device-provided movement properties |
| `ax`, `ay`, `az` | Linear acceleration components |
| `axg`, `ayg`, `azg` | Acceleration components including gravity |
| `acc_ok` | Indicator of adequate GPS accuracy |

Rows need not contain every measurement: GPS and motion sensors update asynchronously.

---

<sub>[← Back to Assignment 2](README.md) · [Urban Computing](../README.md) · [Year 5](../../README.md)</sub>

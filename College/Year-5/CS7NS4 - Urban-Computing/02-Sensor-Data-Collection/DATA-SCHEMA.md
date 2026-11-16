# Recorded data schema

The original CSV export included both metadata comment rows and a shared header for GPS/motion samples. **The original data rows are intentionally not distributed.**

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

[← Assignment 2](README.md)

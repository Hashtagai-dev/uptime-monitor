# heartbeats module

**Owns:** push monitors.

- `GET|POST /push/:token`: hash the token → the monitor → record a successful check (or a failure if `status=down`).
- **Watcher** (every 10 s): heartbeat monitors whose last ping is older than `interval + grace` → a synthetic failed check (`error: "No heartbeat received"`) through the same ingest path (so the confirmation and the alerts behave the same).

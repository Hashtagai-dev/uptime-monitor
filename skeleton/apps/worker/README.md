# apps/worker

The background job process (pg-boss by default). Same modules as the API, separate entrypoint.

**Jobs** (`src/jobs/`):
- `checks.schedule (every second: due monitors → runners)`
- `results.ingest (apply incident logic)`
- `alerts.send (with retries and escalation)`
- `heartbeats.watch (missed pings)`
- `ssl/domain expiry daily`
- `rollups.hourly/daily (latency percentiles, uptime)`
- `checks.retention (drop old partitions)`

**Rules** (`guides/async-work.md`):
- Jobs are idempotent and receive ids, not whole objects.
- Retries with backoff, then a dead-letter state.
- No personal data in payloads or logs.

# 002: Runners and scheduling

**Status:** accepted

- **Scheduler:**
  - one active instance (a Postgres advisory lock; standbys take over);
  - every second selects the monitors with `next_check_at <= now()` (an index), assigns them to
    their regions, sets `next_check_at = now() + interval` (+ jitter up to 10 % to spread the
    load).
- **Runners:**
  - one service per region (a different cloud provider for at least one);
  - they **pull** the assignments over a persistent connection (WebSocket) or a queue per
    region;
  - they run with concurrency limits;
  - they post the results in batches.
  - Heartbeat to the API every 10 s; a runner silent for 60 s → its monitors are reassigned to
    other regions, and the confirmation policy temporarily lowered to the available regions.
- **Private runners:**
  - the same binary installed by the customer;
  - a runner token tied to their team;
  - runs only their private monitors.
- **Timing:** `undici` with the phase timings (DNS, connect, TLS, TTFB, download) stored per
  check for the charts.

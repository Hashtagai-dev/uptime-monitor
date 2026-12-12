# infra/

General rules are in `guides/deploy.md`.

| Process | Notes |
|---|---|
| `web` | Dashboard SPA |
| `status` | Status pages; behind a CDN; can run on a different provider |
| `api` | REST + SSE + runner connections + push endpoint |
| `scheduler` | 2 instances (leader + standby via advisory lock) |
| `runner` | One deployment per region; at least one on a different cloud provider |
| `postgres` | Partitioned checks; a monthly partition job |

- **Self-monitoring:**
  - an external dead man's switch (e.g. healthchecks.io) pinged by the scheduler every minute;
  - an alert if the scheduler stops, the runners go silent, or the ingest lag > 30 s.
- **Local:** `docker compose` with postgres, the api, the scheduler, one runner, `mailpit`; a
  test target container that can be made to fail on demand.
- **Retention jobs:** create next month's partition; drop the partitions older than the
  retention after the rollups.

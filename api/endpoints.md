# Endpoints

All routes under `/api/v1` with a session or an API key.

| Area | Method & path | Notes |
|---|---|---|
| Monitors | `GET /monitors` (with the current status, uptime 24h/30d, the last latency) · `POST /monitors` · `GET/PATCH/DELETE /monitors/:id` · `POST /monitors/:id/pause\|resume` · `POST /monitors/test` (run once now, from one region, no storage) | `422` for SSRF-denied targets with the reason |
| Checks | `GET /monitors/:id/checks?from=&to=&region=` · `GET /monitors/:id/latency?range=24h\|7d\|30d&bucket=` (percentiles) | |
| Uptime | `GET /monitors/:id/uptime?ranges=24h,7d,30d,90d` · `GET /monitors/:id/daily?days=90` | |
| Incidents | `GET /incidents?status=open` · `GET /incidents/:id` · `POST /incidents/:id/acknowledge` · `POST /incidents/:id/updates` (`{ status, message, publish }`) · `PATCH /incidents/:id` (cause) | |
| Maintenance | `GET/POST/PATCH/DELETE /maintenance` | |
| Alerts | `GET/POST/PATCH/DELETE /alert-channels` · `POST /alert-channels/:id/test` · `GET/POST /escalation-policies` | |
| Status pages | `GET/POST/PATCH /status-pages` · `PUT /status-pages/:id/components` · `GET /status-pages/:id/subscribers` | |
| Heartbeat | `GET\|POST /push/:token?status=up\|down&msg=&ping=` | Public; rate-limited; `200 ok` |
| Runners | `POST /runners/register` · WebSocket `/runners/connect` · `POST /runners/results` (batch) | Runner tokens |
| Public status | `GET https://status.example.com/` · `/api/summary.json` · `/feed.rss` · `POST /subscribe` | Served by `apps/status` |

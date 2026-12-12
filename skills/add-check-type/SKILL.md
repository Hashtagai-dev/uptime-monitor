---
name: add-check-type
description: Add a monitor type to the uptime monitor (e.g. gRPC health, SMTP, WebSocket, Postgres/Redis connection, browser/Playwright check) - settings schema, runner implementation with timeouts and SSRF rules, success conditions, timing phases, dashboard form and tests.
---

# Add a check type

1. **Settings schema:** what the user configures; the defaults; the validation (including the
   target safety rules).
2. **Runner implementation** in `packages/checks/<type>.ts`: `run(settings, { timeoutMs,
   signal }) → { ok, latencyMs, phases?, statusCode?, error? }`. Always respect the timeout and
   the abort signal; resolve and check the IPs before connecting.
3. **Success conditions:** what counts as up/degraded/down; clear error messages ("Connection
   refused on port 5432").
4. **Dashboard:** a type card, the form section, the test-run output.
5. **Resources:** heavy checks (browser) run on dedicated runners with lower concurrency.
6. **Tests:** against local test containers (up, down, slow, wrong response); the timeout
   respected; private targets refused on shared runners.

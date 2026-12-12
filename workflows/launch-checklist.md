# Launch checklist

- [ ] False-alarm test: drop 1 of every 10 checks randomly for a day → zero alerts.
- [ ] Real outage (stop a test server) → alert within interval × (N + 1) and recovery alert after it returns.
- [ ] Uptime % matches a hand-computed example with maintenance overlap (tested).
- [ ] Shared runners cannot reach 10.0.0.0/8, 169.254.169.254, localhost (tested).
- [ ] Status page serves from cache when the API is down.
- [ ] The monitoring system monitors itself from an external free service (dead man's switch).
- [ ] Every screen has loading, empty, error and content states. Keyboard and contrast are
      checked.
- [ ] Backups with a tested restore. Error tracking, uptime checks and alerts on failed jobs.
- [ ] `guides/security.md` release checklist is done.

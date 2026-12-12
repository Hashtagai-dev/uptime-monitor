# Overview

```
 scheduler (leader) ──► due monitors ──► runners (EU, US, ASIA…) ──► run check (timeouts, safe network)
                                                                    │ result {ok, latency, phases, error, region}
 results.ingest ◄───────────────────────────────────────────────────┘
   ├─ store check row (partitioned)
   ├─ applyCheck (consecutive failures, regions, maintenance) ──► transition? ──► incident open/close ──► alerts (channels, escalation)
   └─ SSE to dashboard
 heartbeat endpoint ◄── customer's cron pings /push/:token ── watcher marks DOWN if no ping within interval + grace
 status pages (cached) ◄── components ← monitors, incidents, maintenance, uptime bars
```

## Concepts

| Concept | Meaning |
|---|---|
| **Monitor** | What to check (type + target + settings), how often, from which regions, the confirmation policy |
| **Check** | One execution result: ok, status code, latency (DNS, connect, TLS, first byte), error, region |
| **Incident** | A down interval of a monitor: started, acknowledged, resolved, the cause, the timeline of updates |
| **Maintenance** | A planned window for some monitors: no status change, no alerts, shown on status pages |
| **Alert channel** | Where notifications go (email, Slack…), with a test button |
| **Escalation policy** | Who is notified when, and repeats until acknowledged |
| **Status page** | Public page with components (groups of monitors), the history, a custom domain, subscribers |

# Anti-patterns

| Don't | Why it breaks | Do instead |
|---|---|---|
| Alerting on every failed check | Alert fatigue; real outages get ignored | Confirmation policy (`incident.ts`) |
| Uptime = successful checks / total checks | Wrong with long intervals; maintenance counted | Incident intervals minus maintenance (`uptime.ts`) |
| Following redirects blindly | A public URL redirecting to `http://169.254.169.254` = SSRF | Re-check each hop's resolved IP against the deny list |
| One runner | A runner network issue looks like a global outage | ≥ 2 regions; require confirmation from more than one |
| Timeouts longer than the interval | Checks pile up | `timeout < interval`; skip when the previous check is still running |
| Status page served by the same app as the dashboard | Goes down with a bad deploy | Separate service + CDN cache + stale-if-error |
| Alert texts like "Monitor 42 failed" | Nobody knows what to do | Name, URL, the error, regions, since when, the incident link |
| One giant `MonitorDetailPage` | Unreadable | `MonitorDetailPage` composes `MonitorHeader`, `UptimeSummary`, `ResponseTimeChart`, `RegionStatusGrid`, `CheckTable`, `IncidentList`, `MonitorSettingsDrawer` |
| A spinner before the chart appears | Slow-feeling | The chart skeleton at the final size; the last 24 h first, the longer ranges on demand |

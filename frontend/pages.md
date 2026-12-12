# Screens

Every screen lists its components (`guides/components.md`) and its states.

| Route | Components | Loading | Empty | Error |
|---|---|---|---|---|
| `/monitors` | `MonitorFilters` (status, tag, search), `MonitorTable` → `MonitorRow` (`StatusBadge` text+icon+colour, name, target, `UptimeBar` last 30 checks, uptime 24h, last latency, region dots), `NewMonitorButton` | Skeleton rows | "Add your first monitor" with type cards (Website, Keyword, Port, Ping, DNS, SSL, Cron job) | Region error |
| New/edit monitor | `MonitorForm`: `TypePicker`, `TargetInput` (with live validation and SSRF reason), `IntervalSelect`, `RegionPicker`, `AdvancedSettings` (method, headers, body, accepted statuses, keyword, JSON path, timeout, confirmation policy), `AlertChannelPicker`, `TestRunButton` → `TestResult` (phases timing) | — | — | Field errors |
| `/monitors/:id` | `MonitorHeader` (status, target link, pause, edit), `UptimeSummary` (24h/7d/30d/90d), `ResponseTimeChart` (by region, p50/p95 lines, range picker), `RegionStatusGrid`, `IncidentList`, `CheckTable` (recent, filter failures) | Chart and table skeletons | "Waiting for the first check…" with a countdown | — |
| `/incidents` · `/incidents/:id` | `IncidentList` (open first), `IncidentHeader` (monitor, duration live, acknowledge), `IncidentTimeline` (checks, alerts sent, updates), `UpdateComposer` (status, message, publish to status page) | Skeleton | "No incidents. 🎉" | — |
| `/maintenance` | `MaintenanceCalendar`, `MaintenanceForm` (title, window, recurrence, monitors) | Skeleton | "No maintenance scheduled" | — |
| `/status-pages/:id` | `StatusPageEditor`: `BrandingPanel`, `ComponentEditor` (groups, monitors, order drag), `DomainSettings`, `LivePreview` | Skeleton | — | Domain verification errors |
| `/alerts` | `ChannelList` → `ChannelCard` (type, name, test, last delivery status), `ChannelForm`, `EscalationPolicyEditor` | Skeleton | "Add where alerts should go" | Test failure shown inline |

**Public status page** (`apps/status`): `StatusHeader` (logo, overall banner), `ActiveIncidents`,
`UpcomingMaintenance`, `ComponentList` → `ComponentRow` (name, status text, `NinetyDayBar` with
tooltips and a hidden table), `IncidentHistory`, `SubscribeForm`. Server-rendered; no
client JS required.

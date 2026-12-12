# Stack: what can be used, and when

## Default: NestJS + PostgreSQL + Node runners

| Part | Choice | Notes |
|---|---|---|
| Dashboard | **Angular 20+** | Charts: ECharts or uPlot (fast for many points) |
| Status pages | Small server-rendered app (Angular SSR or plain templates) behind a CDN | Must stay up when the main app is down |
| API | **NestJS** | |
| Scheduler | One leader (Postgres advisory lock) that computes due checks every second | |
| Runners | **Node.js** (`undici` for HTTP with timing phases, `net` for TCP, `dns/promises`, `tls` for certificates, system `ping` or raw ICMP) | One per region; pull work over HTTPS/WebSocket |
| DB | **PostgreSQL 16** with **monthly partitions** for check results (or TimescaleDB) | Retention by dropping partitions |
| Queue | Redis streams or pg-boss | |

## Track B: Next.js

Next.js 15+ for the dashboard and the status pages. Same backend.

## Other options

| Option | Notes |
|---|---|
| Uptime Kuma (single Node process + SQLite) | Simplest self-hosted; one region |
| Gatus (Go, config as YAML) | Monitoring as code |
| Upptime (GitHub Actions + Pages) | No servers; 5-minute minimum interval |

## Not recommended

| Option | Why |
|---|---|
| Running checks from the same server as the monitored app | Both go down together |
| Alerting on a single failed check | Constant false alarms; people mute the alerts |
| Storing every check forever in one table | Slow queries; keep raw 30–90 days, rollups longer |

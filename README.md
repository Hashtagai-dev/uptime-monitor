# Blueprint: uptime-monitor

A tool that watches websites and services and tells you when they break:
- **monitors:** HTTP(S) (status, keyword, JSON value), TCP port, ping, DNS record, **SSL
  certificate expiry**, domain expiry, **heartbeat/cron** (your job pings us; silence = down);
- checks every 30 s–24 h from **several regions**; a monitor goes **down only when confirmed**
  (several failures, more than one region) to avoid false alarms;
- **incidents** with a timeline, acknowledgement, root-cause notes;
- **alerts** by email, Slack, Discord, Telegram, Microsoft Teams, SMS, webhooks, with
  escalation and repeat reminders;
- **maintenance windows** (alerts paused, shown on the status page);
- **response time charts**, uptime % (24 h, 7 d, 30 d, 90 d);
- **public status pages** with components, a 90-day bar, incident history, a custom domain and
  subscriptions.

> **You are the agent.** Read `start/how-to-work.md` once. It says how to read this Blueprint
> without wasting tokens, what you may decide alone and how to verify.

## Start here

| The request is… | Read, in this order |
|---|---|
| **A new monitoring tool** | `start/questionnaire.md` (ask) → `start/spec-driven.md` → `start/stack.md` → `architecture/` → `skeleton/README.md` → `data/` → `api/` → `backend/` → `frontend/` |
| Avoiding false alarms | `architecture/decisions/001-checks-and-incidents.md` → `backend/modules/incidents/examples/incident.ts` |
| Uptime percentages | `backend/modules/reports/examples/uptime.ts` |
| Running checks at scale, regions | `architecture/decisions/002-runners.md` |
| Status pages | `frontend/pages.md` → `architecture/decisions/003-status-pages.md` |
| Alert channels | `skills/add-alert-channel/` |

Always read `architecture/overview.md` and `architecture/anti-patterns.md` first.

## Map

```
uptime-monitor/
├── start/          how to work · questionnaire · stack choices · spec-driven process
├── architecture/   overview · anti-patterns · security · references · decisions/
├── data/           data model + PostgreSQL schema
├── api/            endpoints · real-time
├── backend/        module structure · one README per module · examples of the hard parts
├── frontend/       screens with their components and states · design
├── infra/          processes, environments, deploy
├── skeleton/       the folder tree of the project you will create, with a README per folder
├── guides/         shared engineering guides (UI states, queues, data fetching, components…)
├── skills/         tasks the agent can run (installed into .claude/skills)
└── workflows/      new project · launch checklist
```

## Non-negotiable rules

1. **Alert on transitions, not on checks:** a monitor goes down after N consecutive failures confirmed from more than one region, and recovers after M successes.
2. **Uptime is computed from incident intervals, minus maintenance,** never by counting checks; percentages are rounded down.
3. **The monitoring system must be more reliable than what it monitors:** runners in separate regions/providers, and it alerts when it can't check.
4. **Checks are safe:** no requests to private networks from shared runners, strict timeouts, no following redirects into internal hosts.
5. **Status pages are static-fast and stay up when the main app is down** (CDN cached, served separately).
6. **Every alert says what failed, since when, from where, and links to the incident.**
7. **Every screen has loading, empty, error and content states** (`guides/ui-states.md`).
8. **Componentize every screen and write human-readable code** (`guides/components.md`):
   - a page composes;
   - repeated items and named UI concepts are components;
   - full names, small functions, no clever one-liners.
9. **If no stack is requested**, use the defaults in `start/stack.md`.

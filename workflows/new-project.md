# Workflow: new project from this Blueprint

1. **Questionnaire** (`start/questionnaire.md`). Record the answers in
   `specs/000-foundation/spec.md`.
2. **Foundation:**
   - Pick the stack (`start/stack.md`).
   - Scaffold with the official generators.
   - Copy the skeleton READMEs (skill `folder-readmes`).
   - Set up lint, format, tests, CI and docker compose.
3. **Data:** migrations from `data/schema.sql`, plus a seed with realistic sample data.
4. **Slices, in order.** Each one is a spec, then tasks, then verification (`start/spec-driven.md`):
   1. HTTP monitors from one region + check history + up/down with confirmation + email alerts.
   2. Dashboard: list, detail with response time chart and uptime %.
   3. Incidents with timeline, acknowledge, notes.
   4. Public status page with components and 90-day bars.
   5. More check types: keyword, TCP, ping, DNS, SSL expiry, heartbeat.
   6. Multi-region runners + regional confirmation.
   7. Alert channels (Slack, Telegram, Discord, Teams, SMS, webhook) + escalation.
   8. Maintenance windows, status page subscriptions and custom domains, API.
5. **Verify each slice:**
   - lint, test, build;
   - open every screen in its four states;
   - test permissions with a second user.
6. Then `launch-checklist.md`.

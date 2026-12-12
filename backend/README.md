# backend/

**Read when:** building the API, the scheduler, the runners or the status app.

```
apps/api/src/modules/
├── monitors/      CRUD, target validation (SSRF rules), test run
├── checks/        ingest batches → state → incidents (examples/incident.ts)
├── incidents/     open/resolve, acknowledge, updates, publish
├── maintenance/   windows, recurrence
├── alerts/        channels (adapters), escalation, repeat reminders, delivery log
├── heartbeats/    push endpoint + watcher (missed = failure)
├── reports/       uptime (examples/uptime.ts), latency percentiles, daily bars, rollups
└── status-pages/  editor API + snapshot generation for apps/status
apps/scheduler/    leader election, claim_due_checks, dispatch per region
apps/runner/       connect, run checks (packages/checks), post results
```

## Examples (the hard parts; type-checked and tested)

| File | Shows |
|---|---|
| `modules/incidents/examples/incident.ts` | Down only after N failures from enough regions; recovery after M successes; maintenance |
| `modules/reports/examples/uptime.ts` | Uptime % from incident intervals minus maintenance; daily bars |
| `../data/schema.sql` | One open incident per monitor, partitioned checks, `claim_due_checks` with jitter, `in_maintenance` |

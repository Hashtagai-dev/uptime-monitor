# checks module

**Owns:** ingest.

For each result batch, per monitor in a transaction:
1. Insert the `checks` rows.
2. Lock `monitor_state`.
3. `in_maintenance`.
4. `applyCheck` (`../incidents/examples/incident.ts`).
5. Save the state.
6. On `went_down` → insert an incident (the unique open index guards duplicates) + enqueue the alerts.
7. On `recovered` → set `resolved_at` + enqueue the recovery alerts.

After the commit: SSE to the dashboard; regenerate the status page snapshot if the status changed.

# 001: Checks, confirmation and incidents

**Status:** accepted

- **Per monitor:** an interval (30 s – 24 h), a timeout (< interval), the regions (≥ 1; default
  2), a policy `{ failuresToDown: 3, successesToUp: 2, regionsToConfirm: 2 }` (adjustable).
- **Check success rules by type:**
  - **HTTP:** the status in the accepted list (default 200–399); the optional keyword
    present/absent; the optional JSON path equals; the latency ≤ the threshold (an optional
    "degraded" state);
  - **TCP:** connect;
  - **ping:** a reply within the timeout (packet loss ≤ X %);
  - **DNS:** a record equals the expected;
  - **SSL:** valid, the chain trusted, the hostname matches, the days to expiry > the warning
    threshold (a separate "expiring" alert, not down);
  - **heartbeat:** a ping received within `interval + grace`.
- **Ingest** (`examples/incident.ts`):
  - `applyCheck` per result;
  - `went_down` → open an incident (one open per monitor, `data/schema.sql`);
  - `recovered` → resolve it.
  The state is persisted per monitor (`monitor_state`) and updated in the same transaction as
  the incident.
- **When the failure is ambiguous** (all regions fail at once on many unrelated monitors) →
  suspect the runners: alert the platform operators, not the customers.
- **Retry on failure:** after a failure, the next check runs sooner (min(interval, 20 s)) so the
  confirmation is fast.

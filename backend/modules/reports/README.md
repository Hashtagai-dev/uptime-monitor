# reports module

**Owns:** read models.

- **Uptime:** `uptimePercent` (`examples/uptime.ts`) with the incident intervals (open ones end at now) and the maintenance windows; cached per monitor and range, invalidated on incident changes.
- **Latency:** hourly rollups (p50, p95, p99, avg, count per region) from the raw checks; the charts read the rollups beyond 48 h.
- **Retention:** raw checks 90 days (dropping the partitions), rollups 2 years.

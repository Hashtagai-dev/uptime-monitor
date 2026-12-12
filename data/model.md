# Data model

```
teams 1─* monitors 1─1 monitor_state · 1─* checks (partitioned by month) · 1─* incidents 1─* incident_updates
teams 1─* maintenance_windows *─* monitors · alert_channels · escalation_policies
teams 1─* status_pages 1─* components *─* monitors · status_page_subscribers · runners (regions + private)
```

| Entity | Key fields | Rules |
|---|---|---|
| **monitors** | `type`, `name`, `target`, `settings` jsonb, `interval_s`, `timeout_ms`, `regions[]`, `policy` jsonb, `paused`, `next_check_at`, `push_token_hash` (heartbeat) | `timeout_ms < interval_s * 1000` |
| **monitor_state** | `status`, `consecutive_failures`, `consecutive_successes`, `failing_regions[]`, `down_since`, `last_check_at` | One row per monitor |
| **checks** | `monitor_id`, `at`, `region`, `ok`, `status_code`, `latency_ms`, `phases` jsonb, `error` | Partitioned by month |
| **incidents** | `monitor_id`, `started_at`, `acknowledged_at/by`, `resolved_at`, `cause`, `published` | One open per monitor |
| **maintenance_windows** | `starts_at`, `ends_at`, `monitors`, `title`, `recurrence` | `ends_at > starts_at` |
| **status_pages / components** | slug, custom domain, theme; components with monitors and manual status | |

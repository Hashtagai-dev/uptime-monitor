# features/

| Folder | Routes | Owns |
|---|---|---|
| `monitors/` | `/monitors` | All monitors with status |
| `monitor-detail/` | `/monitors/:id` | Charts, checks, incidents |
| `incidents/` | `/incidents` | Open and past incidents |
| `maintenance/` | `/maintenance` | Planned windows |
| `status-pages/` | `/status-pages` | Status page editor |
| `alerts/` | `/alerts` | Channels and policies |
| `settings/` | `/settings/*` | Team, API keys, regions |

Each feature has:
- `<feature>.routes.ts`;
- `pages/` (routed screens: data + four states);
- `components/` (presentational);
- `<feature>.service.ts`.

A feature never imports another feature.

# <Product name>

<One sentence: which services are monitored and who must be alerted.>

## Run locally

```bash
pnpm install
docker compose -f infra/docker-compose.yml up -d
pnpm db:migrate && pnpm db:seed
pnpm dev
```

## Map

| Folder | What it is |
|---|---|
| `apps/web` | Dashboard |
| `apps/status` | Public status pages |
| `apps/api` | REST API |
| `apps/scheduler` | Schedules checks |
| `apps/runner` | Runs checks per region |
| `packages/checks` | Check implementations |
| `specs/` | What we build and why |

Each folder has its own README. Read it before changing that folder.

## Rules

- Alert on confirmed transitions.
- Uptime from incidents minus maintenance.
- Runners in several regions.
- Checks never reach private networks.
- Status pages served separately and cached.
- Pages compose components. Every screen has loading, empty, error and content states.

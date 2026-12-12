# skeleton/

The folder tree of the **project you will create**, with the README of each folder at the same
path (`skeleton/apps/api/README.md` → `apps/api/README.md`). `PROJECT_README.md` becomes the
root `README.md`. Skill: `folder-readmes`.

The default stack is shown. For other stacks, keep the same folders and rules
(`start/stack.md` maps them).

```
<project>/
├── README.md                    ← PROJECT_README.md
├── apps/
│   ├── web/                     Angular 20+ (dashboard)
│   │   └── src/app/
│   │       ├── core/  layout/  shared/ui/   (shared/ui/uptime-bar, response-time-chart, status-badge)
│   │       └── features/        auth, monitors, monitor-detail, incidents, maintenance, status-pages (editor), alerts, settings
│   ├── status/                  public status pages (server-rendered, cached at the edge)
│   ├── api/                     NestJS
│   ├── scheduler/               decides which checks are due, dispatches to runners
│   └── runner/                  executes checks (one deployment per region)
├── packages/
│   ├── checks/                  http, tcp, ping, dns, ssl, keyword implementations
│   ├── shared/
│   └── db/
├── e2e/
├── infra/
└── specs/
```

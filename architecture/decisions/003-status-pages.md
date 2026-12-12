# 003: Status pages

**Status:** accepted

- **Content:**
  - the page name, logo, colours;
  - **components** (each → one or more monitors, or manual status);
  - the overall status banner;
  - the active incidents with updates;
  - the scheduled maintenance;
  - a **90-day bar** per component (`dailyBars` from `uptime.ts`);
  - the incident history (paginated);
  - subscribe by email/RSS/webhook.
- **Component status from monitors:**
  - worst of operational / degraded / partial outage / major outage;
  - overridable manually during an incident.
- **Incidents on status pages** are written by humans:
  - the status (investigating, identified, monitoring, resolved);
  - the message;
  - the affected components.
  Automatic incidents can be published with a template, or kept private until someone writes
  an update.
- **Serving:**
  - `apps/status` renders HTML from a JSON snapshot (regenerated on every change and every
    minute);
  - the CDN cache 30 s with `stale-if-error`;
  - custom domains via TLS on demand (Caddy) or a CDN custom hostname.
- **Accessibility:**
  - statuses as text + icon + colour;
  - the bars have tooltips and a table alternative;
  - fast on slow networks (< 50 KB, no client JS needed).

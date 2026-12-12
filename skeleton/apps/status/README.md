# apps/status

Public status pages. Behaviour in the Blueprint's `architecture/decisions/003-status-pages.md`.

- Renders from a JSON snapshot per page (written by the API on changes and every minute).
- `Cache-Control: public, max-age=30, stale-if-error=86400`.
- No client JavaScript required; optional small script for live refresh.

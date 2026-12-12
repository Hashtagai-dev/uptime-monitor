# Design

The tokens and general rules are in `guides/frontend.md`. This product's specifics:

- **Status vocabulary** (the same everywhere, always text + icon + colour):
  - Up / Operational (green, check);
  - Degraded (amber, warning);
  - Down / Major outage (red, cross);
  - Maintenance (blue, wrench);
  - Paused / Pending (grey).
- **Uptime bars:** one bar per check (dashboard) or per day (status page); colour by uptime
  (100 % green, ≥ 99 % light green, ≥ 95 % amber, below red), with the exact value in a
  tooltip and an accessible table.
- **Response time charts:** p50 solid, p95 dashed, per region in distinct hues; incidents shaded
  as bands; the y-axis in ms from 0.
- **Live durations:** "Down for 12 min" ticking; the absolute times on hover.
- **Status pages:** calm and trustworthy; the brand colour only for the header; the status
  colours reserved for statuses.

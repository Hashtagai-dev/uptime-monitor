# References

What was studied to write this Blueprint, and what was taken. No code was copied.

| Source | Taken |
|---|---|
| [louislam/uptime-kuma](https://github.com/louislam/uptime-kuma) | Monitor types (HTTP, keyword, JSON query, TCP, ping, DNS, push/heartbeat, certificate expiry), retries before down, many notification providers, maintenance windows, status pages with groups and 90-day bars |
| [TwiN/gatus](https://github.com/TwiN/gatus) | Conditions on responses (status, body, latency, certificate), alerting thresholds (failure/success thresholds) |
| [Upptime](https://github.com/upptime/upptime) | Status page from history, incident issues |
| Better Stack / Atlassian Statuspage docs | Multi-region confirmation, escalation policies, incident updates, subscribers, component groups |
| Google SRE book (Monitoring, Alerting on SLOs) | Alert on symptoms, avoid noise, actionable alerts |

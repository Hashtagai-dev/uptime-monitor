# alerts module

**Owns:** alert delivery.

- **Adapters:** one per channel type (`send(alert) → result`); a test button per channel.
- **The message:** the monitor name, the target, the status, the first error, the failing regions, since when / the duration, the incident link; a recovery message with the downtime.
- **Escalation:** level 1 at once → if not acknowledged in X min, level 2 … → repeat every Y min until acknowledged/resolved.
- **Delivery log** per alert with retries (3, backoff); a failed delivery shows in the dashboard.
- **Flood control:** max N alerts per channel per minute; when many monitors go down together, send one summary alert.

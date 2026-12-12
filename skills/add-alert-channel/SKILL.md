---
name: add-alert-channel
description: Add a notification channel to the uptime monitor (e.g. WhatsApp, Mattermost, Google Chat, Opsgenie, ntfy, Pushover, phone call) - config form with encrypted secrets, message formatting for down/recovered/expiring, rate limits, delivery errors, test button and tests.
---

# Add an alert channel

1. **Config schema:** the fields (webhook URL, token, chat id…), which are secret (encrypted),
   the validation; the docs link for how to get them.
2. **Adapter:** `send(alert)` for the types `down`, `recovered`, `expiring` (SSL/domain),
   `test`; format for the channel (Markdown/blocks/cards) with: the monitor name, the target,
   the status, the error, the regions, since/duration, the incident link.
3. **Errors:** classify (invalid config → mark the channel broken and show it; temporary →
   retry; rate-limited → respect `Retry-After`).
4. **Limits:** the provider's message length and rate; truncate safely.
5. **Test button:** sends a clearly marked test alert.
6. **Tests:** recorded HTTP fixtures; formatting snapshots for each alert type; the retry
   behaviour.

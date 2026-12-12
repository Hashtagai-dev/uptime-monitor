# e2e/

Playwright against a seeded stack.

**Journeys:**
- add https://example.com every 60 s → green within a minute;
- stop the site → after confirmation an email and Slack alert "example.com is DOWN (timeout from EU, US)";
- start it again → recovery alert with the downtime duration;
- create a status page with two components → share the public URL;
- schedule maintenance Saturday 02:00–03:00 → no alerts then; status page shows it.

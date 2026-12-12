# Questionnaire: ask before building

**How to use it:**
- Ask in **one message**, in the person's language. The questions are written for people who
  have never programmed.
- Skip what the request already answers.
- ★ marks the default.
- Record the answers in `specs/000-foundation/spec.md`.

---

**1. Who will use it?**
- a) ★ Our own team, for our own websites and services
- b) Many customers (a monitoring product we sell)

**2. What do you need to watch?** (several)
- a) ★ Websites and APIs (is it up, is it fast, does the page contain a word)
- b) ★ SSL certificates and domain expiry
- c) Servers / ports (database, mail server)
- d) Scheduled jobs (backups, cron) that should report in
- e) Services inside a private network

→ e: a runner installed inside that network (`decisions/002-runners.md`).

**3. How quickly must you know?**
- a) ★ Within 1–3 minutes
- b) Within 30 seconds
- c) Within 10 minutes is fine

→ The check intervals and the cost.

**4. Where should alerts go?** (several: email, Slack, Discord, Telegram, Microsoft Teams,
SMS, phone call, a webhook)

**5. Do you need a public status page for your customers?**
- a) ★ Yes
- b) No

**6. Should it check from several countries?**
- a) ★ Yes, at least two regions
- b) One is enough

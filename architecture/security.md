# Security model

The baseline is in `guides/security.md`.

## Checks (SSRF)

- **Shared runners resolve the target and refuse:**
  - private (10/8, 172.16/12, 192.168/16, fc00::/7);
  - loopback;
  - link-local (169.254/16, fe80::/10, including cloud metadata);
  - multicast;
  - the platform's own ranges.
- **The connection uses the checked IP** (no second DNS lookup → no DNS rebinding); every
  redirect hop is checked again.
- **Private targets require a private runner** that the customer installs in their network.
- **Limits:**
  - the timeouts (≤ 30 s);
  - the response size read (≤ 1 MB for keyword checks);
  - no request bodies larger than 64 KB;
  - the custom headers allowed but secret values encrypted.

## Access

| Capability | Owner | Admin | Member | Viewer |
|---|---|---|---|---|
| Monitors, status pages | ✓ | ✓ | ✓ | read |
| Alert channels and escalation | ✓ | ✓ | — | — |
| API keys, private runners | ✓ | ✓ | — | — |
| Acknowledge / update incidents | ✓ | ✓ | ✓ | — |

## Runners

- Authenticate to the API with per-runner tokens (rotatable).
- Receive only the check definitions they need; secrets (auth headers) decrypted just in time.

## Status pages

- Public by default; optional password or IP allowlist.
- Never expose internal URLs or error details (only the component status and the incident
  text written by humans).
- Subscriber emails confirmed (double opt-in); one-click unsubscribe.

# packages/checks

One file per check type, used by the runners (and by the API for "test run").

| File | Does |
|---|---|
| `http.ts` | undici request with phase timings, redirects checked hop by hop, keyword/JSON conditions |
| `tcp.ts` · `ping.ts` · `dns.ts` · `ssl.ts` · `domain.ts` | |
| `safe-target.ts` | Resolve → deny private/loopback/link-local/metadata ranges → return the IP to connect to |

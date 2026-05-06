---
description: Build a comparable-company (trading multiples) analysis.
argument-hint: <ticker> [peer1,peer2,...]
---

Run the `comp-analysis` skill for `$1`.

If a peer list was supplied as `$2`, use those tickers. Otherwise propose a peer
set of 5–10 names and ask the user to confirm before pulling data.

Required output:

1. **Peer-selection rationale** — one line per peer; one line per excluded
   look-alike.
2. **Comp table** — EV, multiples, growth, margins for each peer, with summary
   stats (min/25/median/mean/75/max).
3. **Implied valuation** — target's metric × median peer multiple → implied EV
   and per-share value.
4. **Caveats** — SBC treatment, one-time adjustments, calendarization notes.

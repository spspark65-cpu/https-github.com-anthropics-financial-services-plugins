---
description: Analyze a multi-leg options strategy — payoff diagram, breakevens, max profit/loss, and Greeks profile.
argument-hint: <underlying> [strategy-name | leg1 leg2 ...]
---

Run the `options-strategy` skill for `$1`.

Parse arguments:
- `$1` — underlying ticker (required).
- `$2` — strategy name (e.g. `bull-call-spread`, `iron-condor`, `straddle`) or a free-form description of the legs.

If `$2` is a named strategy, confirm the standard legs with the user before proceeding (strikes, expiries, quantities). If `$2` is omitted, ask the user to describe the strategy or choose from the common strategies listed in the skill.

Before running any analysis:
1. List all legs in a table and ask the user to confirm or adjust.
2. State whether leg prices are theoretical (BSM) or market-sourced.

Required output sections:
1. **Strategy summary** — legs table, net debit/credit.
2. **Payoff analysis** — max profit, max loss, breakevens.
3. **Payoff diagram** — text table across ±20% range.
4. **Aggregated Greeks** — Δ, Γ, Θ, ν at inception.
5. **Scenario analysis** — P&L grid across price and IV moves.
6. **Trade assessment** — risk/reward, PoP estimate, IV environment check.

For undefined-risk strategies (naked short calls, short straddles), display a prominent warning before any P&L table.

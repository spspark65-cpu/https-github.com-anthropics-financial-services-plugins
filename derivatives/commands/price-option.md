---
description: Price an option and compute its full Greeks profile using Black-Scholes-Merton (European) or Binomial CRR (American).
argument-hint: <underlying> <strike> <expiry> [call|put] [IV%]
---

Run the `options-pricing` skill for `$1`.

Parse arguments:
- `$1` — underlying ticker or description (required).
- `$2` — strike price (required). Accept formats: `150`, `150.00`, `$150`.
- `$3` — expiration date or DTE (required). Accept: `2024-12-20`, `Dec-20`, `30d`, `45dte`.
- `$4` — `call` or `put` (default: ask if ambiguous).
- `$5` — implied volatility in percent (optional; if omitted, ask the user or derive from market price if provided).

If any required argument is missing, ask for it before proceeding. Confirm assumptions (risk-free rate, dividend yield, model choice) explicitly in the output.

Required output sections:
1. **Option summary** — all inputs restated.
2. **Price metrics** — theoretical price, intrinsic value, time value, breakeven.
3. **Greeks** — Δ, Γ, Θ, ν, ρ, vanna, charm.
4. **Scenario grid** — P&L across ±20% underlying and ±5 pp IV.
5. **IV surface context** — where this option sits relative to ATM, skew, and historical vol (if data available).

Flag if the option is deep ITM or OTM (>2 standard deviations from ATM) and note the limitations of BSM in those regions.

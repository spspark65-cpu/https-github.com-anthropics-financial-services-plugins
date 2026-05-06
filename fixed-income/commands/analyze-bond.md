---
description: Analyze a bond's price, yield, duration, convexity, and cash-flow schedule.
argument-hint: <identifier> [settlement-date]
---

Run the `bond-analysis` skill for `$1`.

If no identifier was supplied, ask for one. Acceptable formats: CUSIP, ISIN, or
"Issuer coupon% maturity" (e.g. `AAPL 3.25% 02/2026`).

Defaults: settlement = T+2, day-count per market convention (30/360 for
corporate, Act/Act for Treasuries).

Required output:

1. **Bond summary** — identifier, coupon, maturity, settlement, day-count, call schedule.
2. **Price / yield metrics** — clean price, dirty price, YTM, YTW (if callable),
   current yield, spread to benchmark (name the benchmark).
3. **Risk metrics** — modified duration, Macaulay duration, DV01, convexity,
   approximate price change at ±25 bp and ±100 bp.
4. **Cash-flow schedule** — every payment date, cash flow, discount factor, PV;
   sum = dirty price.

Show the formula used for each metric. Flag if the bond is callable and YTM
overstates expected return.

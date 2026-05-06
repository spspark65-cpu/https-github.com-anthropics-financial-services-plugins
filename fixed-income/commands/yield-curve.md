---
description: Analyze the current yield curve — shape, spreads, forward rates, and macro context.
argument-hint: [curve, e.g. UST | SOFR | EUR-swap] [comparison-date]
---

Run the `yield-curve` skill.

Defaults: U.S. Treasury curve, as of most recent available data. If `$1` is
supplied, use that curve. If `$2` is supplied, compute the shift vs. that date.

Required output:

1. **Spot-rate table** — 3M through 30Y tenors, with change vs. comparison date
   if provided.
2. **Curve shape metrics** — 2s10s, 2s30s, 5s30s, 3M10Y spreads; curvature
   butterfly.
3. **Forward rates** — 1Y×1Y, 2Y×1Y, 5Y×5Y, 2Y×8Y implied forwards with
   formula shown.
4. **Shift decomposition** — parallel, twist, butterfly (only if comparison date
   provided).
5. **Macro context** — policy rate, cycle positioning, real 10Y yield, recession
   signal assessment (with caveat on lead time).
6. **Relative-value observations** — any tenors that look rich or cheap on a
   roll-adjusted basis.

State the data source and as-of date for every rate quoted.

---
description: Check portfolio risk — VaR, stress tests, factor exposures, and limit utilization.
argument-hint: [confidence-level, e.g. 95 | 99] [lookback-days, e.g. 252]
---

Run the `risk-monitor` skill.

Paste your positions or point to a file when prompted. Defaults: 95% confidence,
252-day lookback, historical-simulation VaR, standard stress scenarios.

Required output:

1. **VaR summary** — 1-day and 10-day VaR at the chosen confidence level, expected
   shortfall, top-5 VaR contributors. State method and lookback at the top.
2. **Factor exposures** — market beta, duration, credit spread duration, sector and
   geography weights vs. benchmark.
3. **Stress tests** — portfolio P&L impact for each standard scenario (equity −20%,
   rates ±100 bp, credit spreads +200 bp, USD ±10%, stagflation, liquidity crunch).
   Identify the 3 most-impacted positions per scenario.
4. **Liquidity assessment** — % NAV tradeable in 1 day, largest illiquid position,
   days to liquidate 50% of portfolio.
5. **Limit utilization dashboard** — each limit, current utilization %, and Pass /
   Warn / Breach status.
6. **Risk alerts** — numbered list of breaches/warnings with remediation suggestions.

Never present VaR as a maximum loss. Always label stress tests as scenario analyses,
not probability-weighted forecasts.

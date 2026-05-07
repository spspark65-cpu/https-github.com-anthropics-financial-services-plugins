---
description: Run a routine daily or weekly portfolio review — P&L, top movers, concentration, and action items.
argument-hint: [daily | weekly | mtd] [benchmark-ticker]
---

Run the `portfolio-review` skill.

Paste your positions or point to a file when prompted. Acceptable format:
`ticker, shares, cost_basis, current_price` — one row per position.

Defaults: daily review, SPX benchmark, USD.

Required output:

1. **P&L summary** — period and YTD return, absolute and vs. benchmark.
2. **Top movers** — 5 largest contributors and 5 largest detractors with $ contribution.
   Flag any position that moved >3% in a single day with a noted catalyst.
3. **Concentration check** — top-1/5/10 holdings and largest sector vs. thresholds.
   Flag any breach.
4. **Position-sizing drift** — positions >2pp off target weight (if targets provided).
5. **Upcoming events** — earnings, dividends, lock-ups in the next 5 trading days for
   held positions.
6. **Action items** — numbered list: trims, adds, hedges, thesis checks to run.

For weekly reviews, include the full output. For daily reviews, P&L + top movers +
any threshold breaches suffice.

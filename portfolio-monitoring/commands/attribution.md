---
description: Decompose portfolio returns into allocation, selection, and interaction effects vs. a benchmark.
argument-hint: [period, e.g. 2025-Q1 | 2025-04 | ytd] [grouping, e.g. sector | geography]
---

Run the `performance-attribution` skill.

Provide beginning-of-period and end-of-period portfolio weights and returns, plus
the benchmark weights. Defaults: BHB framework, GICS sector grouping, basis-point
reporting.

Required output:

1. **Return summary** — portfolio, benchmark, and active return for the period and YTD.
2. **Attribution table** — for each sector (or chosen grouping): portfolio weight,
   benchmark weight, active weight, portfolio return, benchmark return, and
   Allocation / Selection / Interaction / Total effects in basis points. Verify that
   the sum reconciles to active return before reporting.
3. **Top contributors and detractors** — 5 names on each side with active weight,
   active return, and bp contribution to alpha.
4. **Factor attribution** — if factor data is available, break active return into
   market beta, size, value, momentum, quality, sector allocation, and residual.
5. **Attribution narrative** — 3–5 sentences: primary driver, allocation vs. selection
   split, any sectors with offsetting signals, what to watch next period.

Use beginning-of-period weights (not end-of-period). Report effects in basis points.
Flag if the identity (sum of effects = active return) does not reconcile.

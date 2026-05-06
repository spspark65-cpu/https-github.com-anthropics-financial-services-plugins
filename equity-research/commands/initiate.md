---
description: Produce a long-form initiating-coverage report on a public company.
argument-hint: <ticker> [horizon]
---

Run the `initiating-coverage` skill for `$1`.

Defaults: 12-month price target, 5-year explicit forecast, three-scenario
probability frame.

Required output, in order:

1. Industry primer
2. Company history
3. Driver tree (forecast at the leaf level, then roll up)
4. Investment thesis (variant view first)
5. Scenario analysis with explicit probabilities summing to 1.0
6. Multi-method valuation reconciliation, including a reverse DCF
7. Probability-weighted recommendation

Cite every historical figure to the source filing. Do not skip the
reverse DCF — it's the discipline check.

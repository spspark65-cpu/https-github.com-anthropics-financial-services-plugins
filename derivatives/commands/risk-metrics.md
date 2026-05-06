---
description: Compute aggregated Greeks, Value-at-Risk, CVaR, and stress-test results for a derivatives portfolio.
argument-hint: <portfolio-description> [confidence%] [horizon-days]
---

Run the `risk-metrics` skill for the portfolio described in `$1`.

Parse arguments:
- `$1` — portfolio description or a list of positions (required). Accept free-form text, a CSV-style list, or a pasted table.
- `$2` — confidence level: `95` or `99` (default: `99`).
- `$3` — VaR horizon in days (default: `1`; enter `10` for regulatory 10-day VaR).

If the portfolio is ambiguous or positions are missing Greeks, ask before proceeding. State the VaR methodology (parametric, historical, or Monte Carlo) that will be used and get confirmation if the choice is non-default.

Required output sections:
1. **Portfolio Greeks summary** — Δ, Γ, Θ, ν aggregated, with top contributors.
2. **Value-at-Risk** — parametric 1-day and 10-day VaR at the requested confidence level.
3. **CVaR / Expected Shortfall** — at the same confidence level.
4. **Stress tests** — standard scenarios table (equity ±10%/±20%, vol spike, vol crush, rate move).
5. **Risk concentration** — flag any position > 20% of delta exposure.
6. **Hedging recommendations** — delta and vega hedge suggestions if exposures are large.

Always accompany VaR with a disclaimer that it is a statistical estimate, not a worst-case loss bound.

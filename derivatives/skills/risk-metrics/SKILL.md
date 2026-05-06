---
name: risk-metrics
description: Compute portfolio-level risk metrics for a derivatives book — aggregated Greeks, Value-at-Risk (VaR), Conditional VaR (CVaR), and scenario stress tests. Use when the user asks about overall portfolio risk, VaR, tail risk, or how a derivatives position contributes to portfolio exposure.
---

# Portfolio Risk Metrics

Aggregate risk exposures across a derivatives book or a mixed equity/options portfolio. Produce Greeks summaries, VaR/CVaR estimates, and stress-test results.

## Inputs to gather

1. **Portfolio positions** — for each position: instrument (equity, option, futures), quantity, current price, and any Greeks already known.
2. **Risk horizon** — 1-day, 10-day, or custom. Default to 1-day.
3. **Confidence level** — 95% or 99%. Default to 99%.
4. **VaR method** — Parametric (delta-normal), Historical simulation, or Monte Carlo. State which is used and why.
5. **Benchmark / base currency** — USD default.

## Required outputs

### 1. Portfolio Greeks summary

| Greek | Total | Top 3 contributors |
|---|---|---|
| Delta ($-equiv.) | | |
| Gamma ($ per $1 move²) | | |
| Theta ($ / day) | | |
| Vega ($ per 1 pp IV) | | |
| Net delta-adjusted exposure | | |

Explain the sign of each Greek at the portfolio level: e.g. net positive gamma benefits from large moves in either direction.

### 2. Value-at-Risk

| Method | 1-day VaR (99%) | 10-day VaR (99%) | 1-day VaR (95%) |
|---|---|---|---|
| Parametric (delta-normal) | | | |
| Historical simulation (if data provided) | | | |
| Monte Carlo (if requested) | | | |

**Parametric VaR formula:**
```
VaR = Portfolio delta-equivalent × S × σ_daily × z
σ_daily = σ_annual / √252
z = 2.326 for 99%; 1.645 for 95%
```

For non-linear books (significant gamma), add the gamma correction:
```
VaR_adjusted ≈ VaR_linear − 0.5 × Γ × (z·σ·S)²
```
Note the sign: positive gamma reduces VaR; negative gamma increases it.

**Scaling VaR to 10 days:** multiply 1-day VaR by √10 (valid only under i.i.d. assumption — flag when this is a poor approximation, e.g. during trending markets).

### 3. Conditional VaR (CVaR / Expected Shortfall)

CVaR = average loss in the worst (1 − confidence) fraction of scenarios.

For parametric: `CVaR = (σ_daily × S × Δ × n(z)) / (1 − c)` where n(·) is the standard normal PDF and c is the confidence level.

Report CVaR alongside VaR — CVaR is more sensitive to tail risk and is increasingly required by regulators (Basel IV, FRTB).

### 4. Stress tests

Run the following standard scenarios and report P&L for each:

| Scenario | Description | Portfolio P&L |
|---|---|---|
| Equity −10% | Underlying drops 10%; IV unchanged | |
| Equity −20% | Underlying drops 20%; IV +10 pp (vol spike) | |
| Equity +10% | Underlying rises 10%; IV unchanged | |
| Vol spike +15 pp | Underlying unchanged; IV rises 15 pp | |
| Vol crush −10 pp | Underlying unchanged; IV falls 10 pp | |
| Parallel rate +100 bp | Risk-free rate rises 100 bp | |
| Correlation breakdown | Apply user-defined scenario | |

Identify the two worst scenarios and explain what market conditions would trigger them.

### 5. Risk concentration

- Which single position accounts for more than 20% of total delta exposure? Flag it.
- Is the portfolio net long or short gamma? What does this mean for P&L in volatile vs. trending markets?
- What is the daily theta bleed in dollar terms? Is it sustainable given the risk budget?

### 6. Hedging recommendations

Based on the Greeks profile:
- If net delta is large, suggest a delta hedge (quantity of underlying or futures required).
- If net vega is large, suggest a vega hedge (which tenor/strike would be most efficient).
- If theta bleed exceeds a threshold (ask the user), flag positions that are the primary contributors.

## Quality bar

- State the assumed volatility (σ) for each position. If IV differs across strikes/expiries, use position-level σ rather than a single number.
- VaR is a point estimate, not a worst-case loss — always accompany it with CVaR and at least one stress scenario.
- For mixed portfolios (stocks + options), convert equity positions to delta-equivalent option notional for consistent aggregation.
- Disclose all model assumptions: normality of returns (parametric), lookback period (historical), number of simulations (MC).
- Regulatory note: parametric VaR underestimates tail risk for non-linear books. Recommend historical or Monte Carlo for portfolios with significant optionality.

## Common mistakes to avoid

- Scaling 1-day VaR to multi-day by multiplying linearly (correct factor is √T, not T).
- Ignoring gamma when the portfolio has significant convexity — linear (delta-normal) VaR can be materially wrong.
- Treating VaR as the maximum loss — it is exceeded on (1 − confidence level) of days by definition.
- Double-counting exposure when a futures contract underlies an options position.
- Reporting vega in annualized terms when the option has a short DTE — vega shrinks to near zero at expiry.

## Related

- `/risk-metrics <portfolio>` — kicks off this workflow.
- `options-pricing` skill — per-option Greeks that feed into the portfolio aggregation.
- `options-strategy` skill — strategy-level risk before rolling up to portfolio level.

---
name: risk-monitor
description: Monitor portfolio risk — Value at Risk, stress tests, factor exposures, and limit utilization. Use when the user wants to check whether the portfolio is within risk limits or to understand tail exposures.
---

# Risk Monitor

Produce a position-level and portfolio-level risk snapshot. Designed for routine
use; run before markets open or after close.

## Inputs to gather

1. **Positions** — same format as `portfolio-review` (ticker, notional, current price).
2. **Risk limits** — if the user has explicit limits (VaR limit, sector limit, beta
   limit), apply them. Otherwise use the defaults below.
3. **Lookback period for VaR** — default 252 trading days (1 year).
4. **Confidence level** — default 95%. Flag if 99% is needed.
5. **Stress scenarios** — default set below; user may add custom scenarios.

## Output structure

### 1. VaR summary

| Metric | Value | Limit | Status |
|---|---|---|---|
| 1-day 95% VaR ($) | | | Pass / Breach |
| 1-day 95% VaR (% NAV) | | 2% | Pass / Breach |
| 10-day 95% VaR (% NAV) | | | |
| Expected shortfall (CVaR, 95%) | | | |

**Method**: Historical simulation (default). If the user specifies parametric or
Monte Carlo, use that and state it. Historical simulation requires daily return
data for each position over the lookback period.

Show the top-5 VaR contributors (position, standalone VaR, marginal VaR).

### 2. Factor exposures

| Factor | Portfolio exposure | Benchmark exposure | Active exposure |
|---|---|---|---|
| Market beta (vs. benchmark) | | 1.0 | |
| Interest rate duration (DV01) | | | |
| Credit spread duration | | | |
| Sector: Technology | % | % | % |
| Sector: Financials | % | % | % |
| *(other sectors)* | | | |
| Geography: US | % | % | % |
| Geography: International | % | % | % |
| Small-cap tilt (SMB proxy) | | | |
| Value tilt (HML proxy) | | | |

Flag any active factor exposure > 15% vs. benchmark without an explicit view.

### 3. Stress tests

Run the following scenarios and show portfolio P&L impact:

| Scenario | Description | Est. portfolio impact ($) | Est. portfolio impact (% NAV) |
|---|---|---|---|
| Equity −20% | Broad market selloff | | |
| Rates +100 bp | Parallel shift up | | |
| Rates −100 bp | Parallel shift down | | |
| Credit spreads +200 bp | Risk-off / credit crunch | | |
| USD +10% | Dollar strengthening | | |
| USD −10% | Dollar weakening | | |
| Stagflation | Equities −15%, rates +150 bp | | |
| Liquidity crunch | Bid-ask widens 5×, forced selling | | |
| *(custom)* | *(user-defined)* | | |

For each scenario, identify the 3 positions most impacted (positive and negative).

### 4. Liquidity assessment

| Metric | Value | Threshold | Status |
|---|---|---|---|
| % NAV in positions tradeable in 1 day (<10% ADV) | | >80% | Pass / Warn |
| Largest illiquid position (% NAV) | | <5% | Pass / Warn |
| Estimated days to liquidate 50% of portfolio | | <5 days | Pass / Warn |

ADV = 3-month average daily volume. If ADV data is unavailable, note it and
flag the position as illiquid by default.

### 5. Limit utilization dashboard

| Limit | Limit value | Current | Utilization | Status |
|---|---|---|---|---|
| VaR limit | | | % | |
| Gross exposure | | | % | |
| Net exposure | | | % | |
| Single-name concentration | | | % | |
| Sector concentration | | | % | |

Color the status: Pass (utilization <80%), Warn (80–99%), Breach (≥100%).

### 6. Risk alerts

List any breaches or warnings as numbered action items:
1. Specify the breach (metric, limit, current value).
2. State the position(s) driving it.
3. Suggest a remediation (trim, hedge, or waive with documented rationale).

## Calculation notes

- **Historical VaR**: rank daily portfolio P&L over lookback period; 5th-percentile
  loss is the 95% VaR.
- **Marginal VaR**: change in portfolio VaR from adding $1 of each position.
- **Stress test**: apply scenario return assumptions to each position's beta/duration
  to the shocked factor.
- If correlation data is unavailable, assume pairwise correlation = 1 for
  conservative VaR (state this assumption explicitly).

## Quality bar

- State the VaR method, lookback period, and confidence level at the top of every output.
- Never present VaR as a maximum loss — it is a percentile, not a worst case.
- If a position lacks return history (new issue, illiquid), use a proxy (sector ETF,
  rating-cohort index) and flag it.
- Stress tests are scenario analyses, not probability-weighted forecasts. Label them
  as such.

## Related

- `/risk-check` — kicks off this workflow.
- `portfolio-review` skill — P&L and top-mover context.
- `performance-attribution` skill — understand which risk bets contributed to returns.

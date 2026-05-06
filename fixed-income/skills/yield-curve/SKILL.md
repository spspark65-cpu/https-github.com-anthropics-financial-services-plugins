---
name: yield-curve
description: Analyze the current yield curve — shape, shifts, spreads, and forward rates. Use when the user asks about the rate environment, curve steepness, inversions, or relative value across maturities.
---

# Yield-Curve Analysis

Produce a structured view of the yield curve: shape, historical context, forward rates, and implications for fixed-income positioning.

## Inputs to gather

1. **Curve** — U.S. Treasury (default), SOFR OIS, EUR swap, or other. Confirm if ambiguous.
2. **As-of date** — default to most recent available data.
3. **Comparison date(s)** — e.g. "vs. 3 months ago" or "vs. pre-hiking cycle" for shift analysis.
4. **Purpose** — relative value, duration positioning, or macro commentary.

## Outputs

### 1. Spot-rate table

| Tenor | Spot rate | Change (vs. comparison date) |
|---|---|---|
| 3M | | |
| 6M | | |
| 1Y | | |
| 2Y | | |
| 3Y | | |
| 5Y | | |
| 7Y | | |
| 10Y | | |
| 20Y | | |
| 30Y | | |

### 2. Curve shape metrics

| Metric | Value | Interpretation |
|---|---|---|
| 2s10s spread (10Y − 2Y) | | positive = normal; negative = inverted |
| 2s30s spread (30Y − 2Y) | | steepness measure |
| 5s30s spread (30Y − 5Y) | | long-end slope |
| 3M10Y spread | | policy vs. long-term growth expectations |
| Curvature (butterfly): 2×5Y − 2Y − 10Y | | |

### 3. Forward rates

Derive implied forward rates from the spot curve:

| Period | Implied forward rate | Notes |
|---|---|---|
| 1Y × 1Y (1y fwd, 1y rate) | | |
| 2Y × 1Y | | |
| 5Y × 5Y | | long-run neutral rate signal |
| 2Y × 8Y (10y rate in 2y) | | |

Formula: `f(t1,t2) = [(1+s_t2)^t2 / (1+s_t1)^t1]^(1/(t2−t1)) − 1`.

### 4. Shift decomposition (if comparison date provided)

Break the curve shift into:
- **Parallel shift** — average change across all tenors.
- **Twist** — change in slope (e.g. 2s10s).
- **Butterfly** — change in curvature.

### 5. Macro context

- What is the current Fed Funds target (or equivalent policy rate)?
- Where is the curve relative to the hiking/easing cycle?
- Does the curve shape suggest a recession signal? (Cite the relevant academic/Fed research if invoking the inversion signal.)
- What is the real yield at the 10Y tenor (nominal − breakeven inflation)?

### 6. Relative-value observations

Flag tenors that look rich or cheap on a roll-adjusted basis:
- Roll = yield pickup from rolling down the curve over a holding period.
- Rich/cheap screen: residuals from a fitted Nelson-Siegel or polynomial curve.

## Quality bar

- State the data source (Fed H.15, Bloomberg, ICE BofA) and the as-of date for every rate.
- Never confuse spot rates, par yields, and zero-coupon rates. Specify which is being used.
- Forward rates are expectations under the pure expectations theory — note that term premiums and risk premiums make forwards biased predictors of future spot rates.
- If quoting a spread to identify relative value, also quote the carry and roll-down to make the trade case complete.

## Common mistakes to avoid

- Treating yield-curve inversion as a mechanical recession trigger — it is a probabilistic signal with variable lead time (6–24 months historically).
- Mixing par yields with zero rates in forward-rate calculations.
- Quoting real yields without specifying whether breakeven inflation or realized CPI is used.
- Reporting a steepening/flattening call without specifying the trade expression (which tenors, which instruments).

## Related

- `/yield-curve` — kicks off this workflow.
- `bond-analysis` skill — pricing individual bonds in the context of the current curve.
- `credit-analysis` skill — spread analysis layered on top of the risk-free curve.

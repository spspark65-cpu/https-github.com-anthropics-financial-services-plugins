---
name: bond-analysis
description: Analyze a fixed-income security — price, yield, duration, convexity, and key-rate duration profile. Use when the user asks about a bond's risk metrics, fair value, or price/yield relationship.
---

# Bond Analysis

Produce a structured analytics sheet for a single bond or structured note.

## Inputs to gather

1. **Identifier** — CUSIP, ISIN, or issuer + maturity + coupon (e.g. "Apple 3.25% 2/2026").
2. **Settlement date** — default to T+2 from today.
3. **Price or yield** — if the user provides price, compute yield; if yield, compute price. If both, flag any inconsistency.
4. **Day-count convention** — default to 30/360 (corporate), Act/Act (Treasuries), Act/360 (money market). Confirm if ambiguous.

## Required outputs

### 1. Bond summary

| Field | Value |
|---|---|
| Issuer | |
| CUSIP / ISIN | |
| Coupon | |
| Maturity | |
| Settlement | |
| Day-count | |
| Call / put schedule | |

### 2. Price / yield metrics

| Metric | Value | Notes |
|---|---|---|
| Clean price | | |
| Dirty price (full price) | | accrued interest added |
| Yield to maturity (YTM) | | |
| Yield to worst (YTW) | | if callable/putable |
| Current yield | | coupon / clean price |
| Spread to benchmark | | vs. on-the-run Treasury or swap |

### 3. Risk metrics

| Metric | Value | Formula / notes |
|---|---|---|
| Modified duration | | ΔP/P ≈ −ModDur × Δy |
| Macaulay duration | | weighted avg time to cash flows |
| DV01 (dollar duration) | | $ change per 1 bp move |
| Convexity | | second-order price sensitivity |
| Approximate price change at ±25 bp | | using ModDur + convexity |
| Approximate price change at ±100 bp | | |

### 4. Cash-flow schedule

Show every coupon and principal payment: date, cash flow, discount factor, PV. Sum of PVs should equal dirty price.

### 5. Key-rate duration profile (optional)

If yield-curve data is available, break DV01 into key-rate buckets (2y, 5y, 10y, 30y). Useful for hedging.

## Calculations

- **Dirty price from YTM**: solve `P = Σ CF_t / (1 + y/f)^(t·f)` where f = coupon frequency.
- **Accrued interest**: `coupon/f × (days since last coupon / days in coupon period)` per the applicable day-count.
- **Modified duration**: `MacDur / (1 + y/f)`.
- **Convexity**: `Σ [t(t+1) × CF_t / (1+y/f)^(t+2)] / P / f²`.
- **DV01**: `ModDur × dirty price / 10,000`.

Show the formula used for each metric. If calculations are performed outside a model, note any simplifying assumptions.

## Common mistakes to avoid

- Confusing clean price with dirty price when computing yield.
- Using the wrong day-count convention — verify against the prospectus or Bloomberg's DES page.
- Ignoring embedded options: YTM overstates expected return on callable bonds trading above par. Always quote YTW.
- Mixing annual and semi-annual compounding without flagging it.
- Reporting duration without specifying modified vs. Macaulay.

## Quality bar

- Cite the settlement date and day-count convention explicitly.
- If accrued interest is material (>0.5% of par), flag it.
- Never report a spread without naming the benchmark and its tenor.
- If the bond has embedded options (call, put, make-whole), note that OAS is more appropriate than YTM and offer to run `yield-curve` skill for context.

## Related

- `/analyze-bond <identifier>` — kicks off this workflow.
- `yield-curve` skill — rate environment and relative-value context.
- `credit-analysis` skill — issuer credit quality and spread drivers.

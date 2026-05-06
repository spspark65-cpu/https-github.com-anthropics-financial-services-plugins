---
name: credit-analysis
description: Analyze the credit quality of a bond issuer — leverage, coverage, liquidity, and spread valuation vs. peers and history. Use when the user asks about an issuer's creditworthiness, spread drivers, or relative value in credit markets.
---

# Credit Analysis

Assess the credit quality of a fixed-income issuer and evaluate whether its bonds are fairly priced relative to peers and fundamentals.

## Inputs to gather

1. **Issuer** — company name or ticker.
2. **Bond(s) in scope** — specific CUSIP/ISIN or the full curve.
3. **Rating agency ratings** — Moody's, S&P, Fitch. If unrated, flag it.
4. **Peer set** — similar-rated issuers in the same sector for spread comparison.
5. **Purpose** — new issue decision, existing-position review, or sector allocation.

## Report structure

### 1. Issuer snapshot

| Field | Value | Source |
|---|---|---|
| Company | | |
| Sector / sub-sector | | |
| Moody's / S&P / Fitch | | |
| Rating outlook | | |
| Total debt outstanding | | latest 10-K or 10-Q |
| Debt maturity profile (next 3y) | | |
| Liquidity (cash + revolver availability) | | |

### 2. Credit metrics (last 4 quarters or 3 fiscal years)

| Metric | FY-2 | FY-1 | LTM | Threshold / notes |
|---|---|---|---|---|
| Gross leverage (Debt / EBITDA) | | | | <3×: investment grade comfort |
| Net leverage (Net debt / EBITDA) | | | | |
| Interest coverage (EBITDA / interest) | | | | >3×: typical IG floor |
| FCF / debt | | | | |
| Debt / capital | | | | |
| Revolver utilization | | | | |

Accounting flags: pension obligations, operating-lease capitalization, off-balance-sheet commitments, SBC in EBITDA.

### 3. Refinancing risk

- Debt maturity wall: list all maturities in the next 5 years with $ amount and rate.
- Near-term maturities (within 12 months): assess whether the company can refinance from cash, revolver, or must access capital markets.
- Covenant summary: any maintenance covenants? Springing covenants? Restricted-payment baskets?

### 4. Spread analysis

| Bond | Tenor | Coupon | OAS / Z-spread | vs. IG index | vs. sector avg | vs. own 1Y history |
|---|---|---|---|---|---|---|
| | | | | | | |

- Use **OAS (option-adjusted spread)** for callable bonds; **Z-spread** for bullets.
- Flag if spread is in the top or bottom quartile of 5-year history — contextualizes richness/cheapness.

### 5. Peer comparison

Lock the peer set before computing implied spread:

| Issuer | Rating | Leverage | Coverage | OAS | OAS vs. peer avg |
|---|---|---|---|---|---|

Same anti-comps-creep discipline as `comp-analysis`: define peers before computing the implied fair-value spread.

### 6. Catalysts and risks

- **Positive catalysts**: deleveraging trajectory, asset sales, FCF ramp, rating upgrade potential.
- **Negative catalysts**: M&A risk (event risk premium), covenant pressure, maturity wall, sector headwinds.
- **Fallen-angel risk**: if rated BBB−/Baa3, size the forced-seller impact of a downgrade to high yield.

### 7. Recommendation

State: **Overweight / Marketweight / Underweight** relative to sector/index, with:
- Target OAS and rationale.
- Preferred part of the curve (front end vs. long end) if issuer has multiple bonds.
- Time horizon for the trade.

## Quality bar

- Cite every metric to a filing (10-K, 10-Q, 8-K) with page or note reference.
- Never use EBITDA without defining whether it includes or excludes SBC, restructuring, or stock-comp. Apply consistently across peers.
- If the issuer is loss-making at EBITDA level, switch to debt/revenue and interest coverage using EBIT or CFO.
- OAS requires a model (Bloomberg OAS1, ICE BofA). If not available, use Z-spread and flag the limitation.
- Fallen-angel analysis must size the index impact (% of IG index that would move to HY) — "could be downgraded" is not enough.

## Common mistakes to avoid

- Using gross leverage when net leverage is more informative (cash-rich issuers).
- Ignoring off-balance-sheet debt (operating leases pre-ASC 842, pension underfunding, take-or-pay contracts).
- Comparing spreads across issuers without controlling for call structure or tenor mismatch.
- Treating a stable spread as a thesis confirmation when underlying fundamentals are deteriorating.

## Related

- `/credit-spread <issuer>` — kicks off this workflow.
- `bond-analysis` skill — price and risk metrics for specific bonds.
- `yield-curve` skill — risk-free rate context for absolute spread levels.

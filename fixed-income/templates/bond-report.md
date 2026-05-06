# {{Issuer}} {{Coupon}}% {{Maturity}} — Bond Analysis

**Settlement:** {{YYYY-MM-DD}} | **Day-count:** {{30/360 | Act/Act | Act/360}} |
**Currency:** {{USD}}

## Bond summary

| Field | Value |
|---|---|
| Issuer | |
| CUSIP / ISIN | |
| Coupon | % |
| Coupon frequency | semi-annual / annual / quarterly |
| Maturity | |
| Settlement | |
| Day-count | |
| Call / put schedule | none / {{date @ price}} |
| Rating (Moody's / S&P) | |

## Price / yield metrics

| Metric | Value | Notes |
|---|---|---|
| Clean price | | |
| Accrued interest | | |
| Dirty price | | |
| Yield to maturity | % | |
| Yield to worst | % | |
| Current yield | % | coupon / clean price |
| Benchmark | {{on-the-run Xyr UST}} | |
| Spread to benchmark | bp | {{Z-spread / OAS / G-spread}} |

## Risk metrics

| Metric | Value |
|---|---|
| Macaulay duration | yrs |
| Modified duration | yrs |
| DV01 | $ per $1M face |
| Convexity | |
| ΔP at −100 bp | % |
| ΔP at −25 bp | % |
| ΔP at +25 bp | % |
| ΔP at +100 bp | % |

## Cash-flow schedule

| Date | Cash flow ($) | Discount factor | PV ($) |
|---|---|---|---|
| | | | |
| **Total** | | | **= dirty price** |

## Key assumptions

- **WACC / discount rate:** derived from Treasury curve + spread as of settlement.
- **Reinvestment assumption:** YTM assumes coupons reinvested at the same rate.
- **Accrued-interest formula:** `coupon/f × (days since last coupon / days in period)`.

---

*This material is for informational purposes only and does not constitute
investment advice, an offer, or a solicitation. Verify all figures against
primary sources before relying on them.*

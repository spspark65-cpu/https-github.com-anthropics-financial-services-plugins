# {{Company}} ({{TICKER}}) — DCF

**Valuation date:** {{YYYY-MM-DD}} | **Currency:** {{USD}} | **Forecast horizon:**
{{5}} years | **Cash flow:** unlevered FCF

## Assumptions

| Driver | FY+1 | FY+2 | FY+3 | FY+4 | FY+5 | Source |
|---|---|---|---|---|---|---|
| Revenue growth % |  |  |  |  |  |  |
| Gross margin % |  |  |  |  |  |  |
| Operating margin % |  |  |  |  |  |  |
| Effective tax rate % |  |  |  |  |  |  |
| D&A % of revenue |  |  |  |  |  |  |
| Capex % of revenue |  |  |  |  |  |  |
| ΔNWC % of Δrevenue |  |  |  |  |  |  |

## WACC

| Input | Value | Source |
|---|---|---|
| Risk-free rate (10y UST) |  |  |
| Equity risk premium |  |  |
| Beta (5y, levered) |  |  |
| Cost of equity (CAPM) |  | calc |
| Pre-tax cost of debt |  |  |
| Tax rate |  |  |
| After-tax cost of debt |  | calc |
| Equity weight (market) |  |  |
| Debt weight (market) |  |  |
| **WACC** |  | **calc** |

## Cash flow build ($M)

| Line | FY+1 | FY+2 | FY+3 | FY+4 | FY+5 |
|---|---|---|---|---|---|
| Revenue |  |  |  |  |  |
| EBIT |  |  |  |  |  |
| EBIT × (1 − t) |  |  |  |  |  |
| + D&A |  |  |  |  |  |
| − Capex |  |  |  |  |  |
| − ΔNWC |  |  |  |  |  |
| **UFCF** |  |  |  |  |  |
| Discount factor |  |  |  |  |  |
| **PV(UFCF)** |  |  |  |  |  |

## Terminal value

- **Method 1 — Gordon growth:** g = {{2.5}}%, TV = FCF₆ / (WACC − g) = $
- **Method 2 — Exit multiple:** EBITDA_FY5 × {{x}}× = $
- **Reconciled TV:** $

## Bridge to per-share value

| Step | $M |
|---|---|
| Σ PV(UFCF) FY+1..+5 |  |
| + PV(Terminal value) |  |
| **Enterprise value** |  |
| − Net debt |  |
| − Minority interest |  |
| − Preferred |  |
| + Non-core investments |  |
| **Equity value** |  |
| ÷ Diluted shares (M) |  |
| **Per-share value** | **$** |

## Sensitivity (per-share value)

| WACC \ g | 1.5% | 2.0% | 2.5% | 3.0% | 3.5% |
|---|---|---|---|---|---|
| 7.0% |  |  |  |  |  |
| 8.0% |  |  |  |  |  |
| 9.0% |  |  |  |  |  |
| 10.0% |  |  |  |  |  |
| 11.0% |  |  |  |  |  |

## Sanity checks

- [ ] Implied terminal FCF margin plausible vs. mature peers
- [ ] Implied year-5 ROIC consistent with industry economics
- [ ] PV(TV) < 75% of EV
- [ ] Reinvestment rate (g / ROIC) consistent with growth assumption
- [ ] Per-share value within ~50% of trading price (or explained)

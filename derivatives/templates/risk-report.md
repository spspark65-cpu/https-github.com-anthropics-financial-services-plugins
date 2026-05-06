# Portfolio Risk Report

**Date:** {{YYYY-MM-DD}} | **Prepared by:** {{name}} |
**VaR method:** {{Parametric | Historical | Monte Carlo}} |
**Confidence:** {{99% | 95%}} | **Horizon:** {{1-day | 10-day}}

## Portfolio Greeks summary

| Greek | Net value | Largest contributor | 2nd contributor |
|---|---|---|---|
| Delta ($-equiv.) | | | |
| Gamma ($ / $1 move²) | | | |
| Theta ($ / day) | | | |
| Vega ($ / 1 pp IV) | | | |

**Interpretation:**
- Net delta: {{long | short | neutral}} — {{comment on directional exposure}}
- Net gamma: {{positive | negative}} — {{comment on convexity benefit/risk}}
- Daily theta bleed: ${{X}} — {{sustainable | elevated}} relative to risk budget
- Vega profile: {{long | short}} vol — {{comment on IV sensitivity}}

## Value-at-Risk

| Metric | 95% | 99% |
|---|---|---|
| 1-day VaR | $ | $ |
| 10-day VaR (×√10) | $ | $ |
| CVaR / Expected Shortfall (1-day) | $ | $ |

**VaR as % of portfolio NAV:** {{X}}%

Gamma correction applied: {{Yes | No}} — {{comment if material}}

## Stress tests

| Scenario | Underlying Δ | IV Δ | Portfolio P&L | P&L % NAV |
|---|---|---|---|---|
| Equity −10% | −10% | flat | $ | % |
| Equity −20% + vol spike | −20% | +10 pp | $ | % |
| Equity +10% | +10% | flat | $ | % |
| Vol spike +15 pp | flat | +15 pp | $ | % |
| Vol crush −10 pp | flat | −10 pp | $ | % |
| Rates +100 bp | flat | flat | $ | % |
| Worst composite | {{describe}} | {{describe}} | $ | % |

**Two most severe scenarios:** {{scenario 1}} and {{scenario 2}}.

## Risk concentration

| Position | Delta ($) | % of total delta | Flag |
|---|---|---|---|
| {{Position 1}} | | % | {{> 20% — review}} |
| {{Position 2}} | | % | |
| **Total** | | 100% | |

Positions exceeding 20% of total delta: {{list or "none"}}

## Hedging recommendations

**Delta hedge:** {{To neutralize net delta of $X, sell/buy Y shares of Z (or N futures contracts).}}

**Vega hedge:** {{To reduce vega by $X, consider buying/selling an ATM option with expiry T and notional N.}}

**Theta management:** {{Current bleed of $X/day. Positions driving theta: list top 3.}}

## Limitations and assumptions

- Parametric VaR assumes normally distributed returns — underestimates tail risk for non-linear books.
- √T scaling assumes i.i.d. daily P&L — may underestimate 10-day VaR in trending markets.
- Greeks computed at current market prices; they shift as the underlying moves (especially gamma-heavy positions).
- Stress scenarios are illustrative; actual losses may be larger in correlated market dislocations.

---

*VaR is a statistical estimate at the stated confidence level, not a worst-case loss bound.
CVaR provides a better measure of tail risk. This report is for risk-management purposes only
and does not constitute investment advice.*

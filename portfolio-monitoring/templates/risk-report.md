# Risk Report — {{Portfolio name}}

**As of:** {{YYYY-MM-DD}} | **Method:** {{Historical simulation | Parametric | Monte Carlo}} |
**Lookback:** {{252}} days | **Confidence:** {{95}}% | **Currency:** {{USD}}

## VaR summary

| Metric | Value | Limit | Status |
|---|---|---|---|
| 1-day 95% VaR ($) | | | |
| 1-day 95% VaR (% NAV) | % | 2% | Pass / Warn / Breach |
| 10-day 95% VaR (% NAV) | % | | |
| Expected shortfall (CVaR 95%) | % | | |

**Top VaR contributors:**

| Ticker | % NAV | Standalone VaR | Marginal VaR |
|---|---|---|---|

## Factor exposures

| Factor | Portfolio | Benchmark | Active |
|---|---|---|---|
| Market beta | | 1.0 | |
| Interest rate duration (DV01, $K/bp) | | | |
| Credit spread duration | | | |
| Sector: Technology | % | % | % |
| Sector: Financials | % | % | % |
| Geography: US | % | % | % |
| Geography: International | % | % | % |

## Stress tests

| Scenario | Portfolio impact ($) | Portfolio impact (% NAV) | Worst 3 positions |
|---|---|---|---|
| Equity −20% | | | |
| Rates +100 bp | | | |
| Rates −100 bp | | | |
| Credit spreads +200 bp | | | |
| USD +10% | | | |
| USD −10% | | | |
| Stagflation (eq −15%, rates +150 bp) | | | |
| Liquidity crunch | | | |
| *(custom)* | | | |

*Stress tests are scenario analyses, not probability-weighted forecasts.*

## Liquidity assessment

| Metric | Value | Threshold | Status |
|---|---|---|---|
| % NAV tradeable in 1 day (<10% ADV) | % | >80% | |
| Largest illiquid position (% NAV) | % | <5% | |
| Days to liquidate 50% of portfolio | days | <5 days | |

## Limit utilization

| Limit | Limit | Current | Utilization | Status |
|---|---|---|---|---|
| 1-day VaR | | | % | |
| Gross exposure | | | % | |
| Net exposure | | | % | |
| Single-name concentration | | | % | |
| Sector concentration | | | % | |

## Risk alerts

1. {{Breach / Warning — metric, current value, positions driving it, remediation}}
2.
3.

---

*VaR is a percentile loss estimate, not a maximum loss. Results depend on the lookback period and correlation assumptions. Verify against primary risk systems before acting.*

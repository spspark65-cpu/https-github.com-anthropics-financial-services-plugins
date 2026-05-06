# {{Underlying}} {{Strike}} {{Call|Put}} {{Expiry}} — Options Analysis

**As of:** {{YYYY-MM-DD}} | **Model:** {{Black-Scholes-Merton | Binomial CRR}} |
**Analyst:** {{name}}

## Option summary

| Field | Value |
|---|---|
| Underlying | |
| Underlying price (S) | $ |
| Option type | Call / Put |
| Strike (K) | $ |
| Expiration | |
| Days to expiry (DTE) | |
| Implied volatility (σ) | % |
| Risk-free rate (r) | % (3-month T-bill as of {{date}}) |
| Dividend yield (q) | % |
| Model | |

## Price metrics

| Metric | Value | Notes |
|---|---|---|
| Theoretical price | $ | |
| Intrinsic value | $ | max(S−K, 0) for call |
| Time value | $ | price − intrinsic |
| Breakeven at expiry | $ | |
| Market mid (if available) | $ | |
| Edge vs. market mid | $ | positive = model says cheap |

## Greeks

| Greek | Value | Per-unit interpretation |
|---|---|---|
| Delta (Δ) | | $ P&L per $1 move in S |
| Gamma (Γ) | | Δ change per $1 move in S |
| Theta (Θ) | $ / day | daily time-decay cost |
| Vega (ν) | $ / 1 pp IV | P&L per 1 pp IV move |
| Rho (ρ) | $ / 1 pp r | P&L per 1 pp rate move |
| Vanna | | Δ change per 1 pp IV move |
| Charm | | daily Δ decay (bleed) |

## Scenario grid (at current DTE)

| Underlying | IV −5 pp | IV flat | IV +5 pp |
|---|---|---|---|
| S × 0.80 | | | |
| S × 0.90 | | | |
| S × 0.95 | | | |
| S (current) | | | |
| S × 1.05 | | | |
| S × 1.10 | | | |
| S × 1.20 | | | |

## Scenario grid (at expiry)

| Underlying | P&L | P&L % of premium |
|---|---|---|
| S × 0.80 | | |
| S × 0.90 | | |
| S × 0.95 | | |
| S (current) | | |
| S × 1.05 | | |
| S × 1.10 | | |
| S × 1.20 | | |

## IV context

- **Moneyness:** {{ITM | ATM | OTM}} by {{X}}% ({{X}} standard deviations)
- **IV vs. HV20:** IV {{X}}% vs. realized vol {{Y}}% — option appears {{rich | fair | cheap}}
- **Term structure:** IV at this expiry is {{X}} pp {{above | below}} the 30-day ATM IV
- **Skew:** this strike is on the {{put skew | call skew | ATM}} part of the vol surface

## Key assumptions

- T calculated as actual calendar days / 365.
- Continuous dividend yield applied (Merton extension to BSM).
- BSM assumes log-normal returns — fat tails and jumps are not modelled.

---

*This material is for informational purposes only and does not constitute
investment advice, an offer, or a solicitation. Verify all figures against
primary sources before relying on them.*

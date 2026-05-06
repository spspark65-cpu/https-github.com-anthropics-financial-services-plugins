---
name: options-pricing
description: Price an option using Black-Scholes (or binomial tree for American options) and compute the full Greeks profile. Use when the user asks about an option's fair value, implied volatility, or sensitivity measures (delta, gamma, theta, vega, rho).
---

# Options Pricing

Produce a complete options analytics sheet: theoretical price, implied volatility, and all first- and second-order Greeks for a single option or a term-structure ladder.

## Inputs to gather

1. **Underlying** — ticker, ETF, index, or futures contract.
2. **Option details** — call or put, strike, expiration date (or DTE).
3. **Market data** (ask the user or state assumptions clearly):
   - Current underlying price (S)
   - Implied volatility (σ) — if not provided, derive from market price using Newton-Raphson IV solver
   - Risk-free rate (r) — default to 3-month T-bill rate; state the value used
   - Dividend yield (q) — default to 0 for non-dividend-paying stocks; use continuous yield approximation for indices
4. **Model** — Black-Scholes-Merton (European), Binomial CRR (American / dividend-paying). State which is used and why.

## Required outputs

### 1. Option summary

| Field | Value |
|---|---|
| Underlying | |
| Option type | Call / Put |
| Strike | |
| Expiration | |
| Days to expiry (DTE) | |
| Underlying price (S) | |
| Implied volatility (σ) | % |
| Risk-free rate (r) | % |
| Dividend yield (q) | % |
| Model | Black-Scholes-Merton / Binomial CRR |

### 2. Price metrics

| Metric | Value | Notes |
|---|---|---|
| Theoretical price | | model fair value |
| Intrinsic value | | max(S−K, 0) for call; max(K−S, 0) for put |
| Time value | | price − intrinsic |
| Breakeven at expiry | | |
| Bid / ask (if provided) | | |
| Edge vs. mid-market | | theoretical vs. market mid |

### 3. Greeks

| Greek | Value | Interpretation |
|---|---|---|
| Delta (Δ) | | $ change per $1 move in S |
| Gamma (Γ) | | change in delta per $1 move in S |
| Theta (Θ) | | $ decay per calendar day |
| Vega (ν) | | $ change per 1 pp move in IV |
| Rho (ρ) | | $ change per 1 pp move in r |
| Vanna | | change in delta per 1 pp move in IV |
| Charm | | daily decay of delta (delta bleed) |

### 4. Scenario grid (price × vol)

Produce a P&L grid across ±20% underlying moves and ±5 pp IV changes at the current DTE, and again at expiry.

### 5. IV surface context (if data available)

- Where does the quoted strike/expiry sit on the vol surface? (ATM, OTM, skew)
- What is the term structure slope at this strike?
- Is IV elevated relative to realized vol (HV20)? Flag if the option appears rich or cheap.

## Formulas

**BSM call price:**
```
d1 = [ln(S/K) + (r − q + σ²/2)·T] / (σ·√T)
d2 = d1 − σ·√T
C  = S·e^(−qT)·N(d1) − K·e^(−rT)·N(d2)
P  = K·e^(−rT)·N(−d2) − S·e^(−qT)·N(−d1)
```

**Greeks (BSM):**
```
Delta (call) = e^(−qT)·N(d1)
Delta (put)  = −e^(−qT)·N(−d1)
Gamma        = e^(−qT)·n(d1) / (S·σ·√T)
Theta (call) = [−S·e^(−qT)·n(d1)·σ / (2√T)] − r·K·e^(−rT)·N(d2) + q·S·e^(−qT)·N(d1)
Vega         = S·e^(−qT)·n(d1)·√T
Rho (call)   = K·T·e^(−rT)·N(d2)
```
where N(·) is the standard normal CDF and n(·) is its PDF.

## Quality bar

- State every assumption (S, σ, r, q, T) explicitly in the output.
- Express theta in per-calendar-day terms (divide annual theta by 365), not per-trading-day.
- Never quote delta as a percentage of the premium — it is a hedge ratio.
- For American options, note whether early exercise is optimal (use binomial tree or Barone-Adesi–Whaley approximation).
- If IV is not given, show the IV-solving iteration converging on the market price.

## Common mistakes to avoid

- Using trading days instead of calendar days for T (use actual/365 or actual/252 consistently and state which).
- Forgetting the continuous dividend yield for index options (e.g. SPX has a non-zero q).
- Reporting vega per 1% IV move instead of per 1 pp — be explicit.
- Mixing up N(d1) and N(d2): N(d1) is the delta hedge ratio; N(d2) is the risk-neutral probability of expiring ITM.
- Applying BSM to American options without noting that early-exercise premium is ignored.

## Related

- `/price-option <underlying> <strike> <expiry>` — kicks off this workflow.
- `options-strategy` skill — multi-leg strategies built from individual option prices.
- `risk-metrics` skill — portfolio-level aggregation of Greeks and VaR.

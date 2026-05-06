---
name: options-strategy
description: Analyze a multi-leg options strategy — payoff diagram, breakevens, max profit/loss, and Greeks profile. Use when the user asks about covered calls, protective puts, spreads, straddles, strangles, butterflies, condors, or any combination of options legs.
---

# Options Strategy Analysis

Evaluate a multi-leg options position: construct the payoff diagram, identify key levels, aggregate Greeks, and assess risk/reward under multiple scenarios.

## Inputs to gather

1. **Underlying** — ticker, price, dividend yield.
2. **Strategy legs** — for each leg: call/put, long/short, strike, expiration, quantity. If the user names a strategy (e.g. "bull call spread"), confirm the legs before proceeding.
3. **Prices** — mid-market price for each leg (ask the user or estimate using BSM with stated IV assumptions).
4. **Objective** — income generation, directional speculation, volatility play, or hedging.

## Common strategies reference

| Strategy | Legs | Outlook |
|---|---|---|
| Covered call | Long 100 shares + Short 1 call | Neutral to mildly bullish; income |
| Protective put | Long shares + Long put | Bullish with downside hedge |
| Bull call spread | Long lower-strike call + Short higher-strike call | Moderately bullish; defined risk |
| Bear put spread | Long higher-strike put + Short lower-strike put | Moderately bearish; defined risk |
| Long straddle | Long call + Long put (same strike, same expiry) | High volatility expected |
| Short straddle | Short call + Short put (same strike, same expiry) | Low volatility expected; unlimited risk |
| Long strangle | Long OTM call + Long OTM put | High volatility; lower cost than straddle |
| Iron condor | Bull put spread + Bear call spread | Range-bound; defined risk |
| Butterfly | Long 1 low call + Short 2 mid calls + Long 1 high call | Pinned to middle strike |
| Calendar spread | Short near-term option + Long far-term option (same strike) | Volatility and time decay play |

## Required outputs

### 1. Strategy summary

- Name the strategy (or label it "custom multi-leg").
- List legs in a table: Type | Strike | Expiry | Long/Short | Qty | Price | Total debit/credit.
- Net premium: debit (cost to enter) or credit (premium received).

### 2. Payoff analysis

| Level | Value |
|---|---|
| Max profit | $ (and at what underlying price) |
| Max loss | $ (and at what underlying price) |
| Lower breakeven | $ |
| Upper breakeven | $ (if applicable) |
| Net debit / credit | $ |

Show the formula used to derive each level. If max loss or profit is "unlimited," state the risk explicitly and flag it.

### 3. Payoff diagram (text table)

Produce a payoff table at expiry across a range of underlying prices (at least 9 points spanning ±20% from current price). Columns: Underlying price | Strategy P&L | P&L % of max risk.

### 4. Aggregated Greeks (at inception)

| Greek | Net position | Interpretation |
|---|---|---|
| Delta | | net directional exposure |
| Gamma | | convexity; sign matters |
| Theta | | daily time-decay P&L |
| Vega | | sensitivity to IV change |

Explain what each Greek means for this specific strategy (e.g. short straddle = short vega = loses money if IV rises).

### 5. Scenario analysis

Evaluate P&L at current DTE and at expiry across:
- Underlying ±5%, ±10%, ±20%
- IV ±5 pp

### 6. Trade assessment

- **Risk/reward ratio**: max profit / max loss (or note if unlimited).
- **Probability of profit (PoP)**: rough estimate using delta of the short strikes as a proxy for probability ITM.
- **Required move**: how much does the underlying need to move for the trade to break even?
- **IV environment check**: is current IV elevated or depressed? How does that affect the strategy's edge?
- **Greeks drift**: how do the Greeks change if the underlying moves 5% (key for gamma-heavy strategies)?

## Quality bar

- Always state whether prices used are theoretical (BSM) or market-sourced.
- For undefined-risk strategies (naked calls, short straddles), prominently flag the unlimited-loss scenario before any P&L analysis.
- For spreads, confirm that leg strikes bracket the current price appropriately for the stated outlook.
- Do not confuse P&L at expiry with P&L before expiry — time value affects the latter.

## Common mistakes to avoid

- Forgetting to account for bid-ask spread when computing net debit/credit — theoretical prices are tighter than executable prices.
- Labeling a short put as "limited risk" without noting that the stock can go to zero (max loss = strike − premium).
- Treating PoP derived from delta as a precise probability — it is a model-dependent approximation.
- Ignoring assignment risk for short options near expiry, especially around ex-dividend dates.
- Computing P&L for a calendar spread as if both legs expire on the same date.

## Related

- `/options-strategy <underlying>` — kicks off this workflow.
- `options-pricing` skill — pricing and Greeks for individual legs.
- `risk-metrics` skill — position-level VaR and stress testing.

---
name: portfolio-review
description: Run a structured daily or weekly portfolio review — P&L summary, top movers, position sizing, and action items. Use when the user wants to check the current state of a portfolio on a routine basis.
---

# Portfolio Review

Produce a structured snapshot of portfolio health for routine daily or weekly review.
This skill is designed to be run repeatedly; output format is consistent so results
are comparable across review cycles.

## Inputs to gather

1. **Portfolio** — paste positions as a table (ticker, shares/notional, cost basis,
   current price) or point to a file. Acceptable formats: CSV, Markdown table, plain list.
2. **Benchmark** — default to S&P 500 (SPX) for equity, Bloomberg US Agg (AGG) for
   fixed income, or a blended benchmark for mixed books.
3. **Review period** — daily (default), weekly, or month-to-date.
4. **Currency** — default USD. Flag cross-currency positions for FX impact.

## Output structure

### 1. P&L summary

| Metric | Value | vs. Benchmark |
|---|---|---|
| Portfolio return (period) | % | +/− % |
| Portfolio return (YTD) | % | +/− % |
| Total market value | $ | |
| Unrealized gain / loss | $ | |
| Realized gain / loss (period) | $ | |

### 2. Top movers

List the 5 largest contributors and 5 largest detractors for the period:

| Rank | Ticker | Position size (% NAV) | Period return | $ contribution |
|---|---|---|---|---|

Flag any position that moved >3% in a single day — note the catalyst if known
(earnings, news, macro).

### 3. Concentration check

| Metric | Value | Threshold | Status |
|---|---|---|---|
| Top 1 holding (% NAV) | | 20% | Pass / Warn |
| Top 5 holdings (% NAV) | | 50% | Pass / Warn |
| Top 10 holdings (% NAV) | | 70% | Pass / Warn |
| Largest sector (% NAV) | | 35% | Pass / Warn |
| Cash (% NAV) | | | |

### 4. Position-sizing drift

Compare current weights to target weights (if provided). Flag positions that have
drifted more than 2 percentage points from target:

| Ticker | Target weight | Current weight | Drift | Action needed |
|---|---|---|---|---|

### 5. Upcoming events (next 5 trading days)

List any portfolio holdings with scheduled events:

| Ticker | Event | Date | Est. move (options-implied) | % NAV affected |
|---|---|---|---|---|
| | Earnings | | | |
| | Dividend ex-date | | | |
| | Lock-up expiry | | | |

If options-implied move is unavailable, write `n/a`.

### 6. Action items

Close the review with a numbered list of concrete actions:
1. Positions to trim (specify size and rationale).
2. Positions to add (specify size and rationale).
3. Hedges to review or add.
4. Thesis checks to run before next review (link to `thesis-tracker` skill).

## Quality bar

- Every P&L figure must be computed from the supplied position data — do not estimate.
- Benchmark comparison must use the same time window as the portfolio return.
- Flag any position for which pricing data is missing or stale (>1 trading day old).
- Concentration thresholds are defaults — if the user has a different mandate,
  apply theirs.
- Do not interpret price moves as thesis confirmation without checking fundamentals.
  "Stock is up, thesis intact" is not an analysis.

## Cadence

- **Daily**: P&L summary + top movers + any threshold breaches.
- **Weekly**: full output including concentration check, drift table, upcoming events.
- **Monthly**: add a performance-attribution section (use `performance-attribution` skill).

## Related

- `/portfolio-review` — kicks off this workflow.
- `risk-monitor` skill — position-level VaR and stress tests.
- `performance-attribution` skill — decompose returns into factor contributions.
- `thesis-tracker` skill — re-check investment thesis for top movers.

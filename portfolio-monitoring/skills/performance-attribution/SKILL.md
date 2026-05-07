---
name: performance-attribution
description: Decompose portfolio returns into allocation, selection, and interaction effects vs. a benchmark. Use when the user wants to understand the sources of outperformance or underperformance over a period.
---

# Performance Attribution

Explain where portfolio returns came from relative to a benchmark, using the
Brinson-Hood-Beebower (BHB) framework. Designed for monthly or quarterly
routine review.

## Inputs to gather

1. **Portfolio holdings and weights** — beginning-of-period and end-of-period, or
   daily weights if available.
2. **Benchmark holdings and weights** — same period. Acceptable: index constituent
   file, or sector weights for a broad benchmark.
3. **Return period** — month, quarter, or YTD.
4. **Grouping** — default by GICS sector; user may specify geography, factor,
   asset class, or duration bucket.

## Framework

Use the Brinson-Hood-Beebower decomposition:

- **Allocation effect**: did we over/underweight sectors that outperformed?
  `A_i = (w_p,i − w_b,i) × (R_b,i − R_b)`
- **Selection effect**: within each sector, did we pick better stocks?
  `S_i = w_b,i × (R_p,i − R_b,i)`
- **Interaction effect**: combined impact of weight and selection decisions.
  `I_i = (w_p,i − w_b,i) × (R_p,i − R_b,i)`
- **Total active return**: `Σ (A_i + S_i + I_i)` = portfolio return − benchmark return.

State all variable definitions at the top of the output.

## Output structure

### 1. Return summary

| | Portfolio | Benchmark | Active (α) |
|---|---|---|---|
| Period return | % | % | % |
| YTD return | % | % | % |
| Annualized (if >1 year) | % | % | % |

### 2. Attribution by sector (or chosen grouping)

| Sector | Port weight | Bench weight | Active weight | Port return | Bench return | Allocation | Selection | Interaction | Total |
|---|---|---|---|---|---|---|---|---|---|
| Technology | % | % | % | % | % | bp | bp | bp | bp |
| Financials | % | % | % | % | % | bp | bp | bp | bp |
| *(others)* | | | | | | | | | |
| **Total** | 100% | 100% | 0% | | | | | | **= active return** |

Express effects in basis points. Sum of Allocation + Selection + Interaction across
all sectors = total active return (verify this identity before reporting).

### 3. Top contributors and detractors

**Top 5 contributors to active return:**

| Ticker | Sector | Active weight | Active return | Contribution to α (bp) |
|---|---|---|---|---|

**Top 5 detractors from active return:**

| Ticker | Sector | Active weight | Active return | Contribution to α (bp) |
|---|---|---|---|---|

### 4. Factor attribution (optional)

If factor data is available (Barra, Axioma, or a simple regression), decompose
active return into:

| Factor | Contribution (bp) |
|---|---|
| Market beta | |
| Size (SMB) | |
| Value (HML) | |
| Momentum | |
| Quality | |
| Sector allocation | |
| Residual (stock-specific) | |

### 5. Attribution summary narrative

Write 3–5 sentences covering:
- The primary driver of outperformance or underperformance.
- Whether alpha came from allocation (macro calls) or selection (stock picking).
- Any sectors where allocation and selection offset each other (mixed signals).
- What to watch in the next period given the attribution results.

## Quality bar

- Verify the identity: sum of all effects = portfolio return − benchmark return.
  If it doesn't reconcile, find the rounding or data error before publishing.
- Use beginning-of-period weights for BHB (not end-of-period). Note if daily
  weighting is used instead.
- Report effects in basis points, not percentages — basis points communicate
  materiality more clearly for attribution.
- Distinguish allocation skill (active sector weighting) from selection skill
  (stock picking within sector). Don't conflate them in narrative.
- If the period is short (<1 month), note that attribution results are noisy
  and may not reflect repeatable skill.

## Common mistakes to avoid

- Using end-of-period weights, which introduces look-ahead bias in BHB.
- Reporting a positive selection effect as skill without checking whether the
  winning stock was a concentrated high-conviction bet or a lucky outlier.
- Omitting the interaction effect — it can be material when active weights and
  active returns are both large.
- Annualizing attribution effects from a single month as if they're sustainable.

## Related

- `/attribution <period>` — kicks off this workflow.
- `portfolio-review` skill — P&L context for the same period.
- `risk-monitor` skill — check whether outperformance was commensurate with risk taken.

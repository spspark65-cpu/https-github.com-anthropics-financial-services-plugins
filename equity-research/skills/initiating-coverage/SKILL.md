---
name: initiating-coverage
description: Produce a long-form initiating-coverage report on a public company — industry primer, 5-year history, full driver tree, scenario analysis with explicit probabilities, and multi-method valuation reconciliation. Use when starting coverage on a name for the first time.
---

# Initiating Coverage

Long-form, first-time coverage of a name. Heavier than the standard
`equity-research` note: builds the full investment frame from scratch.

## When to use

- First publication on a ticker.
- Restart after a coverage gap of >12 months.
- Name has materially changed (transformative M&A, new CEO, new segment
  reporting) and the prior frame is stale.

## Inputs to gather

1. Ticker, audience, time horizon (as in `equity-research` skill).
2. **Industry scope** — which peer set, which sub-industry. The primer
   needs to be specific.
3. **Coverage span** — minimum 5 years of historical financials, ideally
   through one full cycle for the industry.

## Report structure

Use the same `templates/research-report.md` skeleton and add these
sections **before** "Investment thesis":

### Industry primer (1–2 pages)

- Market size, growth rate (5y historical, 5y forward TAM).
- Structure — concentrated vs. fragmented; HHI if available.
- Unit economics typical for the industry (gross margin band, capital
  intensity, working-capital cycle).
- Regulatory frame and how it's changing.
- The 3 forces that have moved sector multiples over the last decade.

### Company history (1 page)

- Founding, IPO, major M&A, CEO transitions.
- 5-year revenue / margin / FCF chart with annotations on regime
  changes.
- Capital allocation track record: cumulative buybacks, dividends, M&A
  spend, ROIIC on reinvested capital.

### Driver tree

Decompose revenue into the smallest forecastable unit:

- For subscription: ARPU × paying users × geo mix
- For transaction: take rate × GMV × payer mix
- For unit-volume: ASP × units × channel mix
- For services: bill rate × utilization × headcount

Forecast each leaf, not the top line. Then roll up.

### Scenario analysis

Three scenarios, **each with an explicit probability that sums to 1.0**:

| Scenario | Probability | 5y revenue CAGR | Terminal margin | PT |
|---|---|---|---|---|
| Bull | 25% | | | |
| Base | 50% | | | |
| Bear | 25% | | | |

Probability-weighted PT goes in the recommendation.

### Multi-method valuation reconciliation

Run **all** of these and reconcile:

- DCF (use `dcf-valuation` skill).
- EV/EBITDA on NTM and out-year, vs. comps (use `comp-analysis` skill).
- P/E on NTM and out-year, vs. comps.
- Sum-of-the-parts if segments have materially different economics.
- Reverse DCF — what does today's price imply for terminal margin and
  growth?

The reconciliation paragraph should explain **why** the methods
disagree, not paper over the gap.

## Quality bar

Same as `equity-research` skill, plus:

- Every history figure cited to the source 10-K / proxy.
- Probability assignments must be defended in 1–2 sentences each, not
  asserted.
- Reverse-DCF must be included — it disciplines the analyst against
  anchoring on price.

## Length

Target 8–15 pages. If under 5, the frame is too thin for an initiation;
fold into the standard `equity-research` note instead.

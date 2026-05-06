---
name: equity-research
description: Conduct equity research on a public company — business overview, financials, drivers, risks, valuation summary, and recommendation. Use when the user asks for company research, an investment thesis, a stock pitch, or a research note.
---

# Equity Research

Produce a structured research note for a public company. Default output is a written
report; if the user asks for a model, use the `dcf-valuation` or `comp-analysis` skills.

## Inputs to gather

Before writing, confirm or ask for:

1. **Ticker / company** (e.g. `AAPL`, `MSFT`).
2. **Audience** — buy-side PM, sell-side client, internal memo, retail.
3. **Time horizon** — 12-month price target vs. long-term thesis.
4. **Sources allowed** — 10-K/Q only, IR materials, third-party (Bloomberg, FactSet),
   web. Default to primary sources first.

If the user has not specified, ask once, then proceed with sensible defaults.

## Report structure

Use `templates/research-report.md` as the skeleton. Sections:

1. **Snapshot** — ticker, price, market cap, EV, fiscal year-end, sector/industry.
2. **Investment thesis** — 3–5 bullets, each one sentence. Lead with the variant view.
3. **Business overview** — what they sell, to whom, how they make money. Segment the
   revenue mix (% by product/geo) with the latest 10-K disclosure.
4. **Financials** — 3–5 year history of revenue, gross margin, EBIT margin, FCF, ROIC,
   net debt. Flag accounting choices that meaningfully affect comparability
   (capitalized R&D, lease treatment, SBC add-back).
5. **Drivers** — the 2–4 variables that move the model. Quantify sensitivity.
6. **Risks** — bear case, base rate of failure for this type of bet, what would falsify
   the thesis.
7. **Valuation** — summary of DCF and comps output, target multiple, target price,
   upside/downside skew.
8. **Catalysts** — next 4 quarters of events that could re-rate the stock.
9. **Recommendation** — Buy / Hold / Sell with conviction level.

## Quality bar

- **Cite sources** for every number. Use this format:
  - `[10-K FY24, p.42]` for 10-K page references
  - `[10-Q Q3-FY25, p.12]` for quarterly filings
  - `[8-K 2025-03-15]` for current reports
  - `[Q3-FY25 call, 14:35]` for transcript quotes
  - `[IR deck, slide 8]` for investor presentations
- **Never fabricate numbers.** If a figure is not in a primary source you can
  cite, write `n/a — not disclosed` and continue. Do not estimate, interpolate,
  or paraphrase a figure you cannot point at. This rule overrides every other
  output requirement — an incomplete report with citable numbers is correct;
  a complete report with invented numbers is wrong.
- **Stress-test the bull case**. The thesis section must include the strongest
  counter-argument, not just the upside.
- **Distinguish facts from interpretation**. Use "the company reported" for facts and
  "we estimate" / "we view" for analyst judgment.
- **No price targets without a model**. If you give a target, the math must be in the
  valuation section or a linked file.

## Disclaimers

Append to every report:

> This material is for informational purposes only and does not constitute investment
> advice, an offer, or a solicitation. Figures are based on public filings and may
> contain errors. Verify before relying on them.

## Related

- `/research-company <ticker>` — kicks off this workflow.
- `dcf-valuation` skill — discounted-cash-flow modeling.
- `comp-analysis` skill — comparable-company multiples.

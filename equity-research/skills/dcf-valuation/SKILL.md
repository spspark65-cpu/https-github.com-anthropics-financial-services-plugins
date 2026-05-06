---
name: dcf-valuation
description: Build a discounted-cash-flow valuation for a public company. Use when the user asks for a DCF, intrinsic value, fair value, or per-share value derived from cash flows.
---

# DCF Valuation

Build a transparent, auditable DCF. Prefer simple and explicit over clever.

## Required header

State explicitly at the top of every model:

- **Currency** (USD, EUR, …) — every line in the model must be in this unit.
- **Cash flow basis** — **nominal** (default) or **real**. If nominal cash
  flows, the discount rate must also be nominal. Mixing them is a silent
  error that misvalues by inflation.
- **Valuation date** — the date as of which the discount factors are computed.

## Standard structure

1. **Forecast horizon** — 5 or 10 years explicit, then a terminal value.
2. **Cash flow definition** — unlevered free cash flow (UFCF):
   `UFCF = EBIT × (1 − tax rate) + D&A − capex − ΔNWC`.
   State the definition at the top of the model.
3. **Driver assumptions**, year by year:
   - Revenue growth (% YoY)
   - Gross margin
   - Operating margin (or opex as % of revenue)
   - Tax rate (effective, not statutory, unless flagged)
   - D&A as % of revenue
   - Capex as % of revenue
   - ΔNWC as % of incremental revenue
4. **Discount rate (WACC)**:
   - Cost of equity via CAPM: `Re = Rf + β × ERP`
   - After-tax cost of debt: `Rd × (1 − t)`
   - Weights at market values, not book.
   - Show every input.
5. **Terminal value** — both methods, and reconcile:
   - Gordon growth: `TV = FCF_{n+1} / (WACC − g)`. Use `g ≤` long-run nominal GDP
     (~2.5–3% for developed markets) unless justified.
   - Exit multiple: `TV = EBITDA_n × multiple`. Multiple should be defended against
     trading comps.
6. **Bridge to equity value**:
   `Equity = EV − net debt − minority interest − preferred + investments`.
   Divide by diluted share count for per-share value.

## Sensitivity

Always include a 2-D sensitivity table: WACC (rows) × terminal growth (cols),
showing per-share value. Highlight the cell at base-case assumptions.

## Sanity checks

Before reporting a target, verify:

- [ ] Implied terminal FCF margin is plausible vs. mature peers.
- [ ] Implied year-5 ROIC is consistent with industry economics.
- [ ] Terminal value is < 75% of EV (otherwise the model is mostly a multiple bet).
- [ ] Reinvestment rate (`g / ROIC`) is internally consistent with growth assumption.
- [ ] Per-share value is within ~50% of trading price; if not, explain why.

## Output

Produce three artifacts:

1. **Assumptions table** — one row per driver, columns for each forecast year.
2. **Cash flow table** — revenue → UFCF, year by year, with PV and cumulative PV.
3. **Valuation bridge** — sum of PV + PV(TV) → EV → equity → per share.

Use the `templates/dcf-model.md` skeleton.

## Common mistakes to avoid

- Mixing nominal cash flows with a real discount rate (or vice versa).
- Using statutory tax rate instead of effective without flagging.
- **Stock-based compensation.** Default: treat SBC as a cash operating
  expense (subtract from EBIT). If you choose to add SBC back, you must
  also increase the diluted share count by the projected RSU/option
  dilution over the forecast period — otherwise per-share value is
  systematically overstated. Never both add SBC back **and** use today's
  diluted share count.
- Terminal growth ≥ WACC (mathematically infinite value — always wrong).
- Anchoring to the current price by reverse-engineering assumptions.

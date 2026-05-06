---
name: comp-analysis
description: Build a comparable-company (trading comps) analysis. Use when the user asks for comps, peer multiples, relative valuation, or trading-multiples valuation.
---

# Comparable-Company Analysis

Value a target by reference to multiples paid for similar public companies.

## Workflow

> **Lock the peer set before computing the implied price.** Write down the
> peer list (with selection rationale) as the first artifact of the analysis.
> Once the implied valuation has been computed, the peer set must not be
> edited to move the answer. If a peer is later excluded, document the
> reason and re-run the analysis from scratch — do not silently swap.
> This rule prevents *comps creep*, the most common abuse of trading-comp
> analysis.

1. **Define the peer set** (5–10 names). Selection criteria, in priority order:
   - Same revenue model and end markets.
   - Similar size (within 0.3×–3× of target by revenue or EV).
   - Similar growth and margin profile.
   - Same geography for tax/discount-rate comparability.

   Document why each peer is in the set, and explicitly call out names that look
   similar but are excluded (and why).

2. **Pull the data** for each peer:
   - Market cap = price × diluted shares.
   - EV = market cap + debt + minority interest + preferred − cash − non-core
     investments.
   - LTM and NTM revenue, EBITDA, EBIT, net income, EPS, FCF.
   - Growth: revenue and EBITDA YoY for current and next year.

   Use a single date for all peers (typically last close). Note the date.

3. **Compute multiples**:
   - EV / Revenue (LTM and NTM)
   - EV / EBITDA (LTM and NTM)
   - EV / EBIT
   - P/E (LTM and NTM)
   - PEG (P/E ÷ growth)
   - FCF yield

   Show min / 25th / median / mean / 75th / max for each.

4. **Apply to target**. Use median (or a defended quartile) × target's metric to get
   implied EV, then bridge to equity and per share.

## Watch out for

- **Stock-based compensation**: peers report wildly different SBC. Decide whether
  to subtract SBC from EBITDA — and apply consistently across all peers.
- **One-time items**: strip out restructuring, impairments, gains/losses on
  divestitures. Show adjustments inline so the reader can re-add.
- **Calendar mismatches**: calendarize peers to a common fiscal period before
  comparing.
- **Negative denominators**: skip P/E or EV/EBITDA if the peer is loss-making —
  don't average in nonsense.
- **"Comps creep"**: choosing a peer set to justify a target. Lock the peer set
  before computing the implied price.

## Output

A single comp table with:

- Peer rows (sorted by EV).
- Columns: market cap, EV, revenue (LTM/NTM), growth, EBITDA margin, multiples.
- A summary block at the bottom: min/median/mean/max per multiple.
- A second mini-table: target's implied EV and per-share value at median peer
  multiples.

Use `templates/comp-table.md` as the skeleton.

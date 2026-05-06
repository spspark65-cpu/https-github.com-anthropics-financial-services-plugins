---
name: thesis-tracker
description: Compare a prior research note against new filings, news, and price action to determine which thesis pillars have strengthened, weakened, or broken. Use when checking whether an existing investment view still holds.
---

# Thesis Tracker

Force a structured re-read of an existing investment thesis against new
information. The point is to catch thesis drift early — not to defend
the original call.

## Inputs

1. **Prior note** — text or file. Must contain enumerated thesis pillars
   (1, 2, 3, …).
2. **New information** — most recent 10-Q, 8-Ks since publication,
   earnings transcripts, material news.
3. **Price action** since publication and vs. sector / index.

If the prior note doesn't have enumerated pillars, extract them yourself
and confirm the list with the user before proceeding.

## Output

A pillar-by-pillar table, one row per thesis pillar:

| # | Pillar | Status | Evidence | Action |
|---|---|---|---|---|
| 1 | {{pillar text}} | Strengthened / Holds / Weakened / Broken | {{specific filing or quote with date}} | {{Hold / Add / Trim / Exit}} |

Then a short narrative under the table:

- **Net assessment** — does the overall thesis still hold? One sentence.
- **What changed in the world** — 2–3 bullets of the new facts that
  drove the status changes.
- **What was wrong in the original frame** — be honest about pillars
  that were mis-specified, not just mis-weighted.
- **Recommended action** — change in rating, target, or weighting; or
  "no change" with rationale.

## Status definitions

- **Strengthened** — new evidence makes this pillar more likely true
  *and* more material than originally framed.
- **Holds** — directionally correct, no material change.
- **Weakened** — partial counter-evidence, but pillar not yet falsified.
  Set a tripwire: what specifically would break it.
- **Broken** — clear evidence the pillar was wrong. Required to mark a
  pillar broken if a tripwire from a prior tracker has triggered.

## Quality bar

- Every status change must cite a specific filing or quote with date.
  "Sentiment is worse" is not evidence.
- A pillar marked "Broken" requires an explicit recommendation change.
  No silent downgrades.
- If price action is up but pillars have weakened, flag the divergence —
  multiple expansion is not the same as thesis confirmation.
- Track your own track record: count strengthened-vs-broken across the
  last N tracker runs to detect confirmation bias.

## Output cadence

Run after each material event (earnings, guidance change, regulatory
action) and at minimum quarterly. A thesis that hasn't been re-checked
in a quarter is stale.

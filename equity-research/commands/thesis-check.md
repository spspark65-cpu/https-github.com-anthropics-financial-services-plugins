---
description: Re-check an existing investment thesis against new filings, news, and price action.
argument-hint: <ticker> [path-to-prior-note]
---

Run the `thesis-tracker` skill for `$1`.

If `$2` is supplied, read it as the prior note. Otherwise ask the user to
paste the prior note or point at the most recent research file for the
ticker.

Required output:

1. Pillar-by-pillar status table.
2. Net assessment paragraph.
3. Recommended action — change in rating / PT / weighting, or explicit
   "no change".

Each status change must cite a specific filing or quote with date. Do
not silently downgrade — broken pillars require an explicit
recommendation change.

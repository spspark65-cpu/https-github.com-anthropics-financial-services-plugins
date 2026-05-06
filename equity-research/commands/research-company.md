---
description: Produce a structured equity-research note for a public company.
argument-hint: <ticker> [audience] [horizon]
---

Run the `equity-research` skill for `$1`.

If no ticker was supplied, ask for one. Otherwise:

1. Confirm or assume audience = internal memo, horizon = 12 months.
2. Gather data from the latest 10-K, 10-Q, and 8-Ks. Cite each figure.
3. Produce the report following the skill's section order, using
   `templates/research-report.md` as the skeleton.
4. End with a recommendation (Buy / Hold / Sell) and conviction level.
5. Append the standard disclaimer.

Do **not** invent numbers. If a figure is unavailable, write `n/a — not disclosed`
and keep going.

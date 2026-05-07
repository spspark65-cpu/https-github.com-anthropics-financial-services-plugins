---
description: Analyze a bond issuer's credit quality, spread vs. peers, and refinancing risk.
argument-hint: <issuer> [peer1,peer2,...]
---

Run the `credit-analysis` skill for `$1`.

If a peer list is supplied as `$2`, use those issuers. Otherwise propose 4–6
same-sector, same-rating peers and ask the user to confirm before pulling
spread data.

Required output:

1. **Issuer snapshot** — ratings, total debt, maturity profile, liquidity.
2. **Credit metrics** — gross/net leverage, interest coverage, FCF/debt over
   the last 3 fiscal years and LTM. Cite each figure to the source filing.
3. **Refinancing risk** — maturity wall for the next 5 years; near-term
   (12-month) refinancing assessment; covenant summary.
4. **Spread analysis** — OAS or Z-spread (state which) vs. IG/HY index, sector
   average, and own 1-year history.
5. **Peer comparison** — spread vs. leverage table; flag outliers.
6. **Catalysts and risks** — including fallen-angel risk if rated BBB−/Baa3.
7. **Recommendation** — Overweight / Marketweight / Underweight with target OAS
   and preferred part of the curve.

Do not fabricate ratings, spreads, or financial figures. Write
`n/a — not disclosed` for any metric not available in public filings.

---
description: Build a DCF valuation for a public company.
argument-hint: <ticker> [horizon-years]
---

Run the `dcf-valuation` skill for `$1`.

Defaults: 5-year explicit forecast, Gordon-growth terminal value, base-case WACC
derived from CAPM with current 10-year Treasury as Rf and a 5.5% ERP.

Required output:

1. **Assumptions table** — every driver, every year, sourced.
2. **Cash flow table** — revenue → UFCF → PV.
3. **Valuation bridge** — sum of PV → EV → equity → per share.
4. **Sensitivity table** — WACC × terminal growth, per-share value.
5. **Sanity-check checklist** from the skill, with each item marked pass/fail.

If any sanity check fails, flag it before reporting a price target — do not
silently smooth it over.

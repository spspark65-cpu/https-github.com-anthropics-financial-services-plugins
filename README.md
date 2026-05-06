# Financial Services Plugins

Claude Code plugins for financial services workflows.

## Plugins

- **equity-research** — Skills, slash commands, and templates for equity research workflows: company analysis, DCF valuation, comparable-company analysis, earnings review, initiating coverage, and thesis tracking.
- **derivatives** — Skills, slash commands, and templates for derivatives workflows: options pricing and Greeks (Black-Scholes-Merton / Binomial CRR), multi-leg strategy analysis (spreads, straddles, condors, etc.), and portfolio risk metrics (VaR, CVaR, stress testing).

## Installation

From a Claude Code session, add this repo as a plugin marketplace:

```
/plugin marketplace add anthropics/financial-services-plugins
/plugin install equity-research
/plugin install derivatives
```

## Repository layout

```
.claude-plugin/marketplace.json
equity-research/
  .claude-plugin/plugin.json
  skills/
    equity-research/SKILL.md
    dcf-valuation/SKILL.md
    comp-analysis/SKILL.md
    initiating-coverage/SKILL.md
    thesis-tracker/SKILL.md
  commands/
    research-company.md
    dcf.md
    comps.md
    earnings-review.md
    initiate.md
    thesis-check.md
  templates/
    research-report.md
    dcf-model.md
    comp-table.md
derivatives/
  .claude-plugin/plugin.json
  skills/
    options-pricing/SKILL.md
    options-strategy/SKILL.md
    risk-metrics/SKILL.md
  commands/
    price-option.md
    options-strategy.md
    risk-metrics.md
  templates/
    options-analysis.md
    risk-report.md
tests/
  validate-plugin.sh
.github/workflows/validate.yml
```

## Validation

Run locally before pushing:

```
bash tests/validate-plugin.sh
```

CI runs the same script on every push and PR.

## Disclaimer

These plugins assist with research workflows. Output is not investment advice.
Verify all numbers against primary sources (10-K, 10-Q, 8-K, company IR) before
relying on them.

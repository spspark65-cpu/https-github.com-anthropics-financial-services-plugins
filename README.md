# Financial Services Plugins

Claude Code plugins for financial services workflows.

## Plugins

- **equity-research** — Skills, slash commands, and templates for equity research workflows: company analysis, DCF valuation, comparable-company analysis, earnings review, initiating coverage, and thesis tracking.
- **fixed-income** — Skills, slash commands, and templates for fixed-income workflows: bond analytics (price/yield/duration/convexity), yield-curve analysis, and credit-spread analysis.
- **portfolio-monitoring** — Skills, slash commands, and templates for routine portfolio workflows: daily/weekly P&L review, position-level VaR and stress testing, and performance attribution.

## Installation

From a Claude Code session, add this repo as a plugin marketplace:

```
/plugin marketplace add anthropics/financial-services-plugins
/plugin install equity-research
/plugin install fixed-income
/plugin install portfolio-monitoring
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
fixed-income/
  .claude-plugin/plugin.json
  skills/
    bond-analysis/SKILL.md
    yield-curve/SKILL.md
    credit-analysis/SKILL.md
  commands/
    analyze-bond.md
    yield-curve.md
    credit-spread.md
  templates/
    bond-report.md
    credit-analysis.md
portfolio-monitoring/
  .claude-plugin/plugin.json
  skills/
    portfolio-review/SKILL.md
    risk-monitor/SKILL.md
    performance-attribution/SKILL.md
  commands/
    portfolio-review.md
    risk-check.md
    attribution.md
  templates/
    portfolio-dashboard.md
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

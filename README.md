# Financial Services Plugins

Claude Code plugins for financial services workflows.

## Plugins

- **equity-research** — Skills, slash commands, and templates for equity research workflows: company analysis, DCF valuation, comparable-company analysis, and earnings review.

## Installation

From a Claude Code session, add this repo as a plugin marketplace:

```
/plugin marketplace add anthropics/financial-services-plugins
/plugin install equity-research
```

## Repository layout

```
equity-research/
  .claude-plugin/plugin.json
  skills/
    equity-research/SKILL.md
    dcf-valuation/SKILL.md
    comp-analysis/SKILL.md
  commands/
    research-company.md
    dcf.md
    comps.md
    earnings-review.md
  templates/
    research-report.md
    dcf-model.md
    comp-table.md
```

## Disclaimer

These plugins assist with research workflows. Output is not investment advice.
Verify all numbers against primary sources (10-K, 10-Q, 8-K, company IR) before
relying on them.

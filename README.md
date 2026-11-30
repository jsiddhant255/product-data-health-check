# Product Data Health Check

An AI-assisted data governance project on a real, messy product catalog.

I take a public grocery product catalog, the same kind of data consumer-goods brands send to e-commerce platforms, and run a small governance program on it from start to finish: profile it, set quality rules, score it, find root causes, define ownership, document it, and use AI as a supervised assistant at each step.

> **AI assists, a human decides.** AI drafts SQL, suggests brand clean-ups and categories, and writes first drafts of documents. Every suggestion is reviewed, and AI accuracy is measured on a hand-checked sample, not assumed.

## Dataset

- **Source:** [Open Food Facts](https://world.openfoodfacts.org), a free, open, crowd-sourced food product database
- **Slice:** products sold in India (up to 10,000 rows)
- **Licence:** Open Database License (ODbL). Data © Open Food Facts contributors.

## Deliverables

| # | Deliverable | Status |
|---|---|---|
| 1 | Data profiling report | ⏳ In progress |
| 2 | Data quality rules (SQL, AI-drafted from plain English) | ⬜ Planned |
| 3 | Quality scorecard and dashboard | ⬜ Planned |
| 4 | Root-cause log (top 5 problems) | ⬜ Planned |
| 5 | Business glossary and data dictionary | ⬜ Planned |
| 6 | Ownership map (RACI) | ⬜ Planned |
| 7 | Lineage diagram | ⬜ Planned |
| 8 | One-page governance policy | ⬜ Planned |
| 9 | AI governance pack (measured accuracy + AI usage policy) | ⬜ Planned |
| 10 | Showcase website | ⬜ Planned |

## Tools

Databricks Free Edition (SQL checks and dashboard) · SQL · Claude (supervised AI assistant) · Google Sheets and Docs · Jira (project tracking) · GitHub · Netlify (showcase site)

## Repository layout

```
sql/    quality checks and profiling queries
docs/   reports, glossary, policies, root-cause log
data/   small extracts and exported results (no secrets, no API keys)
site/   showcase website (static)
```

## Author

Siddhant Joshi, Bengaluru

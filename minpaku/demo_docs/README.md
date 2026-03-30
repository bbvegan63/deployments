# Minpaku Demo Seed Docs

Use these files to seed the demo deployment with a small but coherent operating dataset.

Recommended order:

1. `sc-admin ingest demo_docs/property_sakura_house.md`
2. `sc-admin review`
3. `sc-admin ingest demo_docs/operations_turnover.md`
4. `sc-admin review`
5. `sc-admin ingest demo_docs/pricing_sakura_house.md`
6. `sc-admin review`
7. `sc-admin ingest demo_docs/contacts_ops.md`
8. `sc-admin review`

After that, good demo prompts are:

- `sc --role guest` → `What are the check-in rules for Sakura House Namba?`
- `sc --role housekeeping` → `What is the turnover checklist for Sakura House Namba?`
- `sc --role finance` → `Summarize the pricing policy for Sakura House Namba.`
- `sc --role maintenance` → `Who should I call if Sakura House Namba has a plumbing issue?`


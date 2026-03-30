# Legal Contracts Talk Track

## Opening

Say:

- "This domain is a context-first legal review system."
- "There is no live external business system here like Minpaku; the value is in grounded legal reasoning across different roles."
- "`sc-admin review` is still the framework approval path, but legal judgment stays inside the domain roles."

## Reviewer Lens

Run:

```bash
cd /Users/andrew/backup/work/simply-connect-workspace/deployments/legal-contracts
sc --role reviewer
```

Prompt:

```text
Review Contract-PDF-Samples/contract8_apac_distribution_agreement.md and list the top legal risks first.
```

Say:

- "Reviewer is severity-first."
- "This is the issue-spotting lens."
- "The output should prioritize the biggest legal or business risks before anything else."

Point at:

- risk ordering
- severity framing
- concise remediation direction

## Counsel Lens

Run:

```bash
sc --role counsel
```

Prompt:

```text
Review Contract-PDF-Samples/contract1_hardware_supplier_agreement.md for high-risk clauses.
```

Follow with:

```text
Draft safer replacement language for any high-risk IP ownership or liability clause you find.
```

Say:

- "Counsel moves from issue spotting into drafting."
- "This role should ground replacement language in the clause library, compliance rules, and product facts."

Point at:

- replacement clause language
- grounding in approved patterns

## Compliance Lens

Run:

```bash
sc --role compliance
```

Prompt:

```text
Check Contract-PDF-Samples/contract5_data_processing_agreement.md against GDPR and HIPAA obligations.
```

Say:

- "Compliance is a narrower role."
- "It should focus on regulatory obligations, privacy disclosures, and standing risk flags."

Point at:

- GDPR / HIPAA issues
- explicit compliance mismatches

## Business Lens

Run:

```bash
sc --role business
```

Prompt:

```text
Explain the top issues in Contract-PDF-Samples/contract8_apac_distribution_agreement.md for a non-lawyer.
```

Say:

- "Business gets the same legal truth, but translated into plain English."
- "This is useful when legal needs to brief commercial teams without legal jargon."

Point at:

- clearer plain-English explanation
- negotiation implications

## Framework Boundary

Say:

- "If we stage new context or want to save a corrected clause pattern, that goes through `sc-admin review`."
- "But the legal judgment itself stays in the domain roles."
- "So the framework owns committed context; the domain owns legal decisions."

## Close

Say:

- "Legal Contracts follows the same pattern as the other domains."
- "The difference is that this one is context-first rather than API-first."
- "Roles give us different legal lenses over the same committed body of truth."

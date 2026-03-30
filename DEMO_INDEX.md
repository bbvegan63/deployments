# Demo Index

This is the top-level map for the demo walkthroughs running against the canonical domain deployments.

## Shared setup

Global walkthrough and operator checklist:
- [/Users/andrew/backup/work/simply-connect-workspace/deployments/DEMO_FLOW.md](/Users/andrew/backup/work/simply-connect-workspace/deployments/DEMO_FLOW.md)

Global presenter talk track:
- [/Users/andrew/backup/work/simply-connect-workspace/deployments/DEMO_TALK_TRACK.md](/Users/andrew/backup/work/simply-connect-workspace/deployments/DEMO_TALK_TRACK.md)

Reset helper:
- [/Users/andrew/backup/work/simply-connect-workspace/deployments/reset_demo_state.sh](/Users/andrew/backup/work/simply-connect-workspace/deployments/reset_demo_state.sh)
  - Restores the demo seed baseline on the canonical deployment folders and the local Minpaku backend.

Booking seed helper:
- [/Users/andrew/backup/work/simply-connect-workspace/deployments/seed_demo_booking.sh](/Users/andrew/backup/work/simply-connect-workspace/deployments/seed_demo_booking.sh)

Deployment bootstrap helper:
- [/Users/andrew/backup/work/simply-connect-workspace/deployments/bootstrap_new_deployment.sh](/Users/andrew/backup/work/simply-connect-workspace/deployments/bootstrap_new_deployment.sh)
- [/Users/andrew/backup/work/simply-connect-workspace/deployments/sync_from_canonical.sh](/Users/andrew/backup/work/simply-connect-workspace/deployments/sync_from_canonical.sh)
  - Use `sync_from_canonical.sh` to refresh template-managed files from [/Users/andrew/backup/work/simply-connect-workspace/simply-connect-domains](/Users/andrew/backup/work/simply-connect-workspace/simply-connect-domains).

## Minpaku

Deployment:
- [/Users/andrew/backup/work/simply-connect-workspace/deployments/minpaku](/Users/andrew/backup/work/simply-connect-workspace/deployments/minpaku)

Quick guide:
- [/Users/andrew/backup/work/simply-connect-workspace/deployments/minpaku/DEMO.md](/Users/andrew/backup/work/simply-connect-workspace/deployments/minpaku/DEMO.md)

Best for:
- property vs listing distinction
- live operator flow
- booking confirmation after payment verification

Start with:
```bash
cd /Users/andrew/backup/work/simply-connect-workspace/deployments/minpaku
sc --role operator
```

## Super-Landlord

Deployment:
- [/Users/andrew/backup/work/simply-connect-workspace/deployments/super-landlord](/Users/andrew/backup/work/simply-connect-workspace/deployments/super-landlord)

Quick guide:
- [/Users/andrew/backup/work/simply-connect-workspace/deployments/super-landlord/DEMO.md](/Users/andrew/backup/work/simply-connect-workspace/deployments/super-landlord/DEMO.md)

Best for:
- landlord intent capture
- framework review
- downstream Minpaku handoff

Start with:
```bash
cd /Users/andrew/backup/work/simply-connect-workspace/deployments/super-landlord
sc
```

## Legal Contracts

Deployment:
- [/Users/andrew/backup/work/simply-connect-workspace/deployments/legal-contracts](/Users/andrew/backup/work/simply-connect-workspace/deployments/legal-contracts)

Quick guide:
- [/Users/andrew/backup/work/simply-connect-workspace/deployments/legal-contracts/DEMO.md](/Users/andrew/backup/work/simply-connect-workspace/deployments/legal-contracts/DEMO.md)

Talk track:
- [/Users/andrew/backup/work/simply-connect-workspace/deployments/legal-contracts/DEMO_TALK_TRACK.md](/Users/andrew/backup/work/simply-connect-workspace/deployments/legal-contracts/DEMO_TALK_TRACK.md)

Best for:
- role-based legal review
- severity-first reviewer flow
- counsel/compliance/business lens differences

Start with:
```bash
cd /Users/andrew/backup/work/simply-connect-workspace/deployments/legal-contracts
sc --role reviewer
```

## Decision Pack

Deployment:
- [/Users/andrew/backup/work/simply-connect-workspace/deployments/decision-pack](/Users/andrew/backup/work/simply-connect-workspace/deployments/decision-pack)

Best for:
- multi-role decision workflow
- reviewer / founder / investor / attorney separation
- framework-vs-domain governance pattern

Start with:
```bash
cd /Users/andrew/backup/work/simply-connect-workspace/deployments/decision-pack
sc --role reviewer
```

## Suggested demo order

1. `super-landlord`
Shows landlord intent and framework review.

2. `minpaku`
Shows downstream operator inventory, listing lifecycle, and booking confirmation.

3. `legal-contracts`
Shows context-first, role-specific reasoning without a live external system.

4. `decision-pack`
Shows the same framework/domain split in a multi-stakeholder decision workflow.

## New deployment setup

To create a fresh deployment for a domain on this or another machine:

```bash
cd /Users/andrew/backup/work/simply-connect-workspace/deployments
./bootstrap_new_deployment.sh minpaku /path/to/deployments/minpaku
```

Then edit the generated `.env` or `.env.example` in the target deployment and start:

```bash
/Users/andrew/backup/work/simply-connect-workspace/simply-connect/.venv/bin/sc --data-dir /path/to/deployments/minpaku --role operator
```

If you want that deployment to track the canonical domain templates afterward:

```bash
cd /Users/andrew/backup/work/simply-connect-workspace/deployments
./sync_from_canonical.sh
```

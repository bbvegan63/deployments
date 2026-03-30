# Demo Index

This is the top-level map for the demo overlays and walkthroughs layered onto the domain deployments.

## Shared setup

Global walkthrough and operator checklist:
- [/Users/andrew/backup/work/simply-connect-workspace/deployments/DEMO_FLOW.md](/Users/andrew/backup/work/simply-connect-workspace/deployments/DEMO_FLOW.md)

Global presenter talk track:
- [/Users/andrew/backup/work/simply-connect-workspace/deployments/DEMO_TALK_TRACK.md](/Users/andrew/backup/work/simply-connect-workspace/deployments/DEMO_TALK_TRACK.md)

Reset helper:
- [/Users/andrew/backup/work/simply-connect-workspace/deployments/reset_demo_state.sh](/Users/andrew/backup/work/simply-connect-workspace/deployments/reset_demo_state.sh)
  - Restores the demo seed baseline on the demo deployment folders and the local Minpaku backend.

Booking seed helper:
- [/Users/andrew/backup/work/simply-connect-workspace/deployments/seed_demo_booking.sh](/Users/andrew/backup/work/simply-connect-workspace/deployments/seed_demo_booking.sh)

Deployment bootstrap helper:
- [/Users/andrew/backup/work/simply-connect-workspace/deployments/bootstrap_new_deployment.sh](/Users/andrew/backup/work/simply-connect-workspace/deployments/bootstrap_new_deployment.sh)
- [/Users/andrew/backup/work/simply-connect-workspace/deployments/sync_from_canonical.sh](/Users/andrew/backup/work/simply-connect-workspace/deployments/sync_from_canonical.sh)
  - Use `sync_from_canonical.sh` to refresh template-managed files from [/Users/andrew/backup/work/simply-connect-workspace/simply-connect-domains](/Users/andrew/backup/work/simply-connect-workspace/simply-connect-domains).

## Minpaku

Demo deployment overlay:
- [/Users/andrew/backup/work/simply-connect-workspace/deployments/minpaku-demo](/Users/andrew/backup/work/simply-connect-workspace/deployments/minpaku-demo)

Quick guide:
- [/Users/andrew/backup/work/simply-connect-workspace/deployments/minpaku-demo/DEMO.md](/Users/andrew/backup/work/simply-connect-workspace/deployments/minpaku-demo/DEMO.md)

Best for:
- property vs listing distinction
- live operator flow
- booking confirmation after payment verification

Start with:
```bash
cd /Users/andrew/backup/work/simply-connect-workspace/deployments/minpaku-demo
sc --role operator
```

## Super-Landlord

Demo deployment overlay:
- [/Users/andrew/backup/work/simply-connect-workspace/deployments/super-landlord-demo](/Users/andrew/backup/work/simply-connect-workspace/deployments/super-landlord-demo)

Quick guide:
- [/Users/andrew/backup/work/simply-connect-workspace/deployments/super-landlord-demo/DEMO.md](/Users/andrew/backup/work/simply-connect-workspace/deployments/super-landlord-demo/DEMO.md)

Best for:
- landlord intent capture
- framework review
- downstream Minpaku handoff

Start with:
```bash
cd /Users/andrew/backup/work/simply-connect-workspace/deployments/super-landlord-demo
sc
```

## Legal Contracts

Demo deployment overlay:
- [/Users/andrew/backup/work/simply-connect-workspace/deployments/legal-contracts-demo](/Users/andrew/backup/work/simply-connect-workspace/deployments/legal-contracts-demo)

Quick guide:
- [/Users/andrew/backup/work/simply-connect-workspace/deployments/legal-contracts-demo/DEMO.md](/Users/andrew/backup/work/simply-connect-workspace/deployments/legal-contracts-demo/DEMO.md)

Talk track:
- [/Users/andrew/backup/work/simply-connect-workspace/deployments/legal-contracts/DEMO_TALK_TRACK.md](/Users/andrew/backup/work/simply-connect-workspace/deployments/legal-contracts/DEMO_TALK_TRACK.md)

Best for:
- role-based legal review
- severity-first reviewer flow
- counsel/compliance/business lens differences

Start with:
```bash
cd /Users/andrew/backup/work/simply-connect-workspace/deployments/legal-contracts-demo
sc --role reviewer
```

## Decision Pack

Demo deployment overlay:
- [/Users/andrew/backup/work/simply-connect-workspace/deployments/decision-pack-demo](/Users/andrew/backup/work/simply-connect-workspace/deployments/decision-pack-demo)

Best for:
- multi-role decision workflow
- reviewer / founder / investor / attorney separation
- framework-vs-domain governance pattern

Start with:
```bash
cd /Users/andrew/backup/work/simply-connect-workspace/deployments/decision-pack-demo
sc --role reviewer
```

## Suggested demo order

1. `super-landlord-demo`
Shows landlord intent and framework review.

2. `minpaku-demo`
Shows downstream operator inventory, listing lifecycle, and booking confirmation.

3. `legal-contracts-demo`
Shows context-first, role-specific reasoning without a live external system.

4. `decision-pack-demo`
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

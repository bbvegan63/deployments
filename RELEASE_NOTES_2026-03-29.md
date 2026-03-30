# Release Notes — 2026-03-29

## Summary

This pass completed the framework/domain boundary cleanup, promoted production-worthy fixes back from demo deployments into the main deployments, and packaged a repeatable demo environment.

## Key changes

- `sc-admin` is now consistently framed as the simply-connect framework surface:
  - staging
  - framework review
  - ingest
  - context governance
- `sc` domain roles now own domain work and domain approvals.

- Minpaku:
  - `operator` is the primary operational role
  - property and listing flows are separated more clearly
  - booking confirmation after payment verification is supported
  - operator can surface bookings needing confirmation
  - live property/listing views are handled more deterministically

- Super-Landlord:
  - Minpaku handoff flow is aligned with landlord intent
  - downstream unavailable sync now cleans up attached Minpaku listings before property deletion

- Legal Contracts:
  - added role structure and demo-ready prompts
  - clarified framework approval vs legal domain judgment

- Decision Pack:
  - aligned main deployment docs/profile with the framework-vs-domain governance pattern

## Demo packaging

Fresh demo deployments were created and documented:

- [/Users/andrew/backup/work/simply-connect-workspace/deployments/minpaku-demo](/Users/andrew/backup/work/simply-connect-workspace/deployments/minpaku-demo)
- [/Users/andrew/backup/work/simply-connect-workspace/deployments/super-landlord-demo](/Users/andrew/backup/work/simply-connect-workspace/deployments/super-landlord-demo)
- [/Users/andrew/backup/work/simply-connect-workspace/deployments/legal-contracts-demo](/Users/andrew/backup/work/simply-connect-workspace/deployments/legal-contracts-demo)
- [/Users/andrew/backup/work/simply-connect-workspace/deployments/decision-pack-demo](/Users/andrew/backup/work/simply-connect-workspace/deployments/decision-pack-demo)

Shared helpers and guides:

- [/Users/andrew/backup/work/simply-connect-workspace/deployments/DEMO_INDEX.md](/Users/andrew/backup/work/simply-connect-workspace/deployments/DEMO_INDEX.md)
- [/Users/andrew/backup/work/simply-connect-workspace/deployments/DEMO_FLOW.md](/Users/andrew/backup/work/simply-connect-workspace/deployments/DEMO_FLOW.md)
- [/Users/andrew/backup/work/simply-connect-workspace/deployments/DEMO_TALK_TRACK.md](/Users/andrew/backup/work/simply-connect-workspace/deployments/DEMO_TALK_TRACK.md)
- [/Users/andrew/backup/work/simply-connect-workspace/deployments/reset_demo_state.sh](/Users/andrew/backup/work/simply-connect-workspace/deployments/reset_demo_state.sh)
- [/Users/andrew/backup/work/simply-connect-workspace/deployments/seed_demo_booking.sh](/Users/andrew/backup/work/simply-connect-workspace/deployments/seed_demo_booking.sh)

## Operational note

Main deployments now carry the production-worthy fixes. Remaining differences between main and demo deployments should mostly be:

- `.env`
- committed context/data
- demo guides and talk tracks
- session/staging state

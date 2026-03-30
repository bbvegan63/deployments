# Demo Flow

## Quick Checklist

```bash
cd /Users/andrew/backup/work/simply-connect-workspace/deployments
./reset_demo_state.sh
./seed_demo_booking.sh
```

Then restart the localhost Minpaku backend:

```bash
cd /Users/andrew/backup/work/minpaku_workspace/minpaku
python src/main.py
```

Then use:

- `super-landlord-demo` for landlord intent
- `minpaku-demo` for operator inventory, listings, and booking confirmation

Fastest proven prompts:

- `Mark Unit B available for Minpaku.`
- `show all properties`
- `show all listings`
- `prepare a listing draft for Unit B`
- `publish the latest approved listing`
- `show bookings needing payment confirmation`
- `confirm booking <booking-id> after payment verified`

## Prerequisites

0. Reset the demo state when you want a clean baseline:

```bash
cd /Users/andrew/backup/work/simply-connect-workspace/deployments
./reset_demo_state.sh
```

Optional: seed one booking awaiting operator confirmation:

```bash
cd /Users/andrew/backup/work/simply-connect-workspace/deployments
./seed_demo_booking.sh
```

1. Start the Minpaku backend:

```bash
cd /Users/andrew/backup/work/minpaku_workspace/minpaku
python src/main.py
```

2. In a separate shell, activate the Simply Connect environment:

```bash
cd /Users/andrew/backup/work/simply-connect-workspace/simply-connect
source .venv/bin/activate
```

## Story

This demo shows the intended split:

- `super-landlord-demo` owns landlord intent and framework review
- `minpaku-demo` owns operator actions and live listing management

## Step 1: Landlord makes a property available

```bash
cd /Users/andrew/backup/work/simply-connect-workspace/deployments/super-landlord-demo
sc
```

Prompt:

```text
Mark Unit B available for Minpaku.
```

Then approve the handoff:

```bash
sc-admin review
```

Expected:

- the handoff is committed to `context/minpaku_handoffs.md`
- the property is posted to the localhost Minpaku backend

## Step 2: Minpaku operator sees inventory before listing

```bash
cd /Users/andrew/backup/work/simply-connect-workspace/deployments/minpaku-demo
sc --role operator
```

Prompt:

```text
show all properties
```

Expected:

- `Unit B` appears in property inventory
- `show all listings` should still show zero live listings

This demonstrates that a property can exist before a live listing is published.

## Step 3: Operator prepares and publishes a listing

In the same `sc --role operator` session:

```text
prepare a listing draft for Unit B
```

In the current clean demo baseline, this prepares successfully without extra follow-up.

Approve the draft:

```bash
sc-admin review
```

Back in `sc --role operator`:

```text
publish the latest approved listing
```

Then verify:

```text
show all listings
```

Expected:

- one live listing for Unit B
- successful output should include a `Listing ID`

## Step 4: Show property vs listing distinction

In `sc --role operator`:

```text
show all properties
show all listings
```

Narration:

- properties are physical inventory
- listings are channel-facing publications layered on top of properties

## Step 5: Landlord withdraws availability

Return to `super-landlord-demo`:

```bash
cd /Users/andrew/backup/work/simply-connect-workspace/deployments/super-landlord-demo
sc
```

Prompt:

```text
Mark Unit B unavailable for Minpaku.
```

Then:

```bash
sc-admin review
```

Expected:

- the localhost Minpaku property is removed via the downstream sync
- the downstream sync also deletes any live listings attached to that property

## Step 6: Minpaku operator confirms removal

Back in `minpaku-demo`:

```text
show all properties
show all listings
```

Expected:

- Unit B no longer appears as live inventory/listing

## Working prompts from rehearsal

These exact prompts were verified in the fresh demo deployments:

### Super-Landlord

```text
Mark Unit B available for Minpaku.
Mark Unit B unavailable for Minpaku.
```

### Minpaku operator

```text
show all properties
show all listings
prepare a listing draft for Unit B
publish the latest approved listing
```

## Optional domain approval example

Still in `minpaku-demo`:

```text
show bookings needing payment confirmation
confirm booking <booking-id> after payment verified
```

Expected:

- the first prompt shows any live `PENDING` or `HOLD` bookings that still need operator action
- the operator confirms the booking live in Minpaku
- the booking status changes to `CONFIRMED`
- this is separate from `sc-admin review`, which is only the framework approval path

If you want to seed a provisional demo booking first, create one against localhost:

```bash
curl -X POST 'http://localhost:8000/ucp/bookings/create' \
  -H 'Content-Type: application/json' \
  -d '{"propertyId":"prop-1","guest":{"id":"guest-demo-1","name":"Demo Guest","email":"guest@example.com"},"checkIn":"2026-04-10","checkOut":"2026-04-12","guests":2}'
```

Then use the returned booking ID in:

```text
confirm booking <booking-id> after payment verified
```

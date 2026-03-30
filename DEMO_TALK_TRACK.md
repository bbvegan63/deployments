# Demo Talk Track

## Opening

Say:

- "This demo shows the split between framework governance and domain operations."
- "`super-landlord-demo` is the landlord demo overlay where landlord intent is captured and framework state is committed."
- "`minpaku-demo` is where the downstream operator manages live inventory, listings, and booking confirmation."

## Reset

Run:

```bash
cd /Users/andrew/backup/work/simply-connect-workspace/deployments
./reset_demo_state.sh
./seed_demo_booking.sh
```

Say:

- "I’m resetting the demo overlays and the localhost Minpaku backend to a known baseline."
- "I’m also seeding one booking that will later need operator confirmation."

## Start Backend

Run:

```bash
cd /Users/andrew/backup/work/minpaku_workspace/minpaku
python src/main.py
```

Say:

- "The Minpaku backend is running locally, so the demo is hitting a real live API, not mocked answers."

## Landlord Intent

Run in `super-landlord-demo`:

```bash
cd /Users/andrew/backup/work/simply-connect-workspace/deployments/super-landlord-demo
sc
```

Prompt:

```text
Mark Unit B available for Minpaku.
```

Then:

```bash
sc-admin review
```

Say:

- "The landlord marks a unit available for Minpaku in natural language."
- "The Minpaku sync happens immediately as the domain action."
- "`sc-admin review` is the framework commit step that records this handoff in simply-connect."

Point at:

- successful handoff commit
- Minpaku property ID returned

## Inventory Before Listing

Run in `minpaku-demo`:

```bash
cd /Users/andrew/backup/work/simply-connect-workspace/deployments/minpaku-demo
sc --role operator
```

Prompts:

```text
show all properties
show all listings
```

Say:

- "The property now exists in Minpaku inventory."
- "But there are still zero live listings."
- "That’s intentional: properties are inventory, listings are channel-facing publications layered on top."

Point at:

- `6` properties
- `0` listings

## Listing Lifecycle

Prompt:

```text
prepare a listing draft for Unit B
```

Then:

```text
publish the latest listing draft
show all listings
```

Say:

- "The operator prepares the listing draft inside the Minpaku domain."
- "The draft exists immediately in Minpaku; `sc-admin review` only commits the staged record into simply-connect."
- "The actual publish action is domain-owned by the Minpaku operator."

Point at:

- listing ID returned
- `1` live listing

## Booking Confirmation

Prompt:

```text
show bookings needing payment confirmation
```

Then:

```text
confirm booking <booking-id> after payment verified
```

Say:

- "This is a domain action, not a framework approval."
- "The operator sees which bookings are waiting on confirmation."
- "Once payment is verified, the operator confirms the booking live in Minpaku."

Point at:

- booking ID surfaced by the first prompt
- status changes to `CONFIRMED`

## Withdrawal

Go back to `super-landlord-demo`:

```text
Mark Unit B unavailable for Minpaku.
```

Then:

```bash
sc-admin review
```

Back in `minpaku-demo`:

```text
show all properties
show all listings
```

Say:

- "The landlord withdraws availability upstream."
- "That downstream sync removes both the Minpaku property and any attached live listings immediately."
- "`sc-admin review` still commits the staged withdrawal record into simply-connect."
- "The system returns to the clean baseline."

Point at:

- property count back to `5`
- listing count back to `0`

## Close

Say:

- "The key pattern is consistent throughout."
- "`sc-admin` governs simply-connect framework state."
- "Domain roles own the business operations."
- "That lets us separate committed context from live domain actions cleanly."

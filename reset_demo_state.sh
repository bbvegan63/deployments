#!/usr/bin/env bash
set -euo pipefail

ROOT="/Users/andrew/backup/work/simply-connect-workspace/deployments"
MINPAKU_REPO="/Users/andrew/backup/work/minpaku_workspace/minpaku"
MINPAKU_DATA="$MINPAKU_REPO/data"
MINPAKU_DEMO="$ROOT/minpaku-demo"
SUPER_DEMO="$ROOT/super-landlord-demo"

python3 <<'PY'
from __future__ import annotations

import json
from pathlib import Path

root = Path("/Users/andrew/backup/work/simply-connect-workspace/deployments")
minpaku_repo = Path("/Users/andrew/backup/work/minpaku_workspace/minpaku")
data_dir = minpaku_repo / "data"

properties_path = data_dir / "properties.json"
listings_path = data_dir / "listings.json"
bookings_path = data_dir / "bookings.json"
payment_intents_path = data_dir / "payment-intents.json"


def load_json(path: Path):
    return json.loads(path.read_text(encoding="utf-8"))


def dump_json(path: Path, value) -> None:
    path.write_text(json.dumps(value, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")


properties = load_json(properties_path)
listings = load_json(listings_path)
bookings = load_json(bookings_path)
payment_intents = load_json(payment_intents_path)

kept_properties = [
    prop
    for prop in properties
    if not str(prop.get("hostId") or "").startswith("host-sla-")
]
kept_property_ids = {str(prop.get("id") or "") for prop in kept_properties}

kept_listings = [
    listing
    for listing in listings
    if str(listing.get("propertyId") or "") in kept_property_ids
]

kept_bookings = [
    booking
    for booking in bookings
    if not str(((booking.get("guest") or {}).get("id") or "")).startswith("guest-demo-")
]
kept_booking_ids = {str(booking.get("id") or "") for booking in kept_bookings}

kept_payment_intents = [
    intent
    for intent in payment_intents
    if str(intent.get("bookingId") or "") in kept_booking_ids
]

dump_json(properties_path, kept_properties)
dump_json(listings_path, kept_listings)
dump_json(bookings_path, kept_bookings)
dump_json(payment_intents_path, kept_payment_intents)

(root / "minpaku-demo" / "context" / "listing_publications.md").write_text(
    "# Listing Publications\n\n"
    "_No listing publication records on file. Use `sc --role operator` to prepare a Minpaku listing draft, then ask the operator session to publish the latest listing draft. `sc-admin review` still commits the staged listing record into simply-connect context._\n",
    encoding="utf-8",
)

(root / "super-landlord-demo" / "context" / "minpaku_handoffs.md").write_text(
    "# Minpaku Handoffs\n\n"
    "_No Minpaku handoffs on file. Use `sc` to mark a property available or unavailable for Minpaku, then approve it with `sc-admin review`._\n",
    encoding="utf-8",
)

(root / "super-landlord-demo" / "context" / "properties.md").write_text(
    "# Properties\n\n"
    "## 12 Harbour View Road, Unit A & B\n\n"
    "- Owner: Andrew Chan\n"
    "- Type: Residential duplex\n"
    "- Unit A: 3-bedroom upper floor\n"
    "- Unit B: 2-bedroom lower floor\n"
    "- Shared utilities: Water, electricity (metered separately), building insurance\n",
    encoding="utf-8",
)
PY

rm -f "$MINPAKU_DEMO"/staging/* "$MINPAKU_DEMO"/data/sessions/* 2>/dev/null || true
rm -f "$SUPER_DEMO"/staging/* "$SUPER_DEMO"/data/sessions/* 2>/dev/null || true
find "$MINPAKU_DEMO" "$SUPER_DEMO" -type d -name '__pycache__' -prune -exec rm -rf {} + 2>/dev/null || true

echo "Reset complete."
echo
echo "Backend files restored to demo seed baseline:"
echo "  - 5 base properties"
echo "  - 0 listings"
echo "  - no super-landlord demo properties (host-sla-*)"
echo "  - no demo guest bookings or payment intents"
echo
echo "Demo seed overlays restored on canonical deployments:"
echo "  - minpaku-demo/context/listing_publications.md reset"
echo "  - super-landlord-demo/context/minpaku_handoffs.md reset"
echo "  - super-landlord-demo/context/properties.md reset"
echo "  - staging and session files removed"
echo
echo "Canonical domain behavior should be synced from simply-connect-domains when needed:"
echo "  cd $ROOT"
echo "  ./sync_from_canonical.sh --include-demo"
echo
echo "If the localhost Minpaku backend is already running, restart it now:"
echo "  cd $MINPAKU_REPO"
echo "  python src/main.py"

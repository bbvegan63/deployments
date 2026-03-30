#!/usr/bin/env bash
set -euo pipefail

BASE_URL="${MINPAKU_API_URL:-http://localhost:8000}"

response="$(curl -sf -X POST "$BASE_URL/ucp/bookings/create" \
  -H 'Content-Type: application/json' \
  -d '{"propertyId":"prop-2","guest":{"id":"guest-demo-seed","name":"Demo Guest Seed","email":"guest-seed@example.com"},"checkIn":"2026-04-15","checkOut":"2026-04-17","guests":2}')"

echo "$response"
echo
echo "Next:"
echo "  cd /Users/andrew/backup/work/simply-connect-workspace/deployments/minpaku-demo"
echo "  sc --role operator"
echo "  show bookings needing payment confirmation"

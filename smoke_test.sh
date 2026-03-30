#!/usr/bin/env bash
set -euo pipefail

ROOT="/Users/andrew/backup/work/simply-connect-workspace"
SC_BIN="$ROOT/simply-connect/.venv/bin/sc"

run_sc() {
  local workdir="$1"
  local role="$2"
  local input_text="$3"

  echo
  echo "==> $workdir ($role)"
  printf "%s\n/quit\n" "$input_text" | "$SC_BIN" --data-dir "$workdir" --role "$role"
}

echo "Running simply-connect deployment smoke test..."

run_sc "$ROOT/deployments/minpaku" "operator" "show all properties"
run_sc "$ROOT/deployments/super-landlord" "operator" "/starter"
run_sc "$ROOT/deployments/legal-contracts" "reviewer" "/starter"
run_sc "$ROOT/deployments/decision-pack" "reviewer" "/starter"

echo
echo "Smoke test complete."

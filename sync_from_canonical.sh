#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WORKSPACE_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
CANON_ROOT="$WORKSPACE_ROOT/simply-connect-domains/domains"
DEPLOY_ROOT="$WORKSPACE_ROOT/deployments"

INCLUDE_CONTEXT=0
INCLUDE_DEMO=0
TARGETS=()

usage() {
  cat <<EOF
Usage:
  $(basename "$0") [--include-context] [--include-demo] [domain ...]

Examples:
  $(basename "$0")
  $(basename "$0") minpaku super-landlord
  $(basename "$0") --include-demo minpaku
  $(basename "$0") --include-context super-landlord

What it syncs by default:
  - AGENT.md
  - profile.json
  - admin/
  - extension/
  - roles/

What it does not sync by default:
  - context/
  - .env / .env.example
  - data/
  - staging/
  - demo-only docs

Use --include-context only if you intentionally want to refresh starter
context files from the canonical domain template.
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --include-context)
      INCLUDE_CONTEXT=1
      shift
      ;;
    --include-demo)
      INCLUDE_DEMO=1
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      TARGETS+=("$1")
      shift
      ;;
  esac
done

if [[ ! -d "$CANON_ROOT" ]]; then
  echo "Error: canonical domains dir not found at $CANON_ROOT" >&2
  exit 1
fi

if [[ ${#TARGETS[@]} -eq 0 ]]; then
  TARGETS=(minpaku super-landlord legal-contracts decision-pack)
fi

sync_path() {
  local src="$1"
  local dst="$2"
  if [[ -d "$src" ]]; then
    mkdir -p "$dst"
    rsync -a --delete "$src"/ "$dst"/
  elif [[ -f "$src" ]]; then
    mkdir -p "$(dirname "$dst")"
    cp "$src" "$dst"
  fi
}

sync_domain() {
  local domain="$1"
  local deploy_dir="$2"
  local canon_dir="$CANON_ROOT/$domain"

  if [[ ! -d "$canon_dir" ]]; then
    echo "Skipping $deploy_dir (no canonical domain at $canon_dir)"
    return
  fi

  if [[ ! -d "$deploy_dir" ]]; then
    echo "Skipping $deploy_dir (deployment does not exist)"
    return
  fi

  echo "Syncing $(basename "$deploy_dir") from canonical domain $domain"

  sync_path "$canon_dir/AGENT.md" "$deploy_dir/AGENT.md"
  sync_path "$canon_dir/profile.json" "$deploy_dir/profile.json"
  sync_path "$canon_dir/admin" "$deploy_dir/admin"
  sync_path "$canon_dir/extension" "$deploy_dir/extension"
  sync_path "$canon_dir/roles" "$deploy_dir/roles"

  if [[ $INCLUDE_CONTEXT -eq 1 ]]; then
    sync_path "$canon_dir/context" "$deploy_dir/context"
  fi
}

for domain in "${TARGETS[@]}"; do
  sync_domain "$domain" "$DEPLOY_ROOT/$domain"
  if [[ $INCLUDE_DEMO -eq 1 ]]; then
    sync_domain "$domain" "$DEPLOY_ROOT/${domain}-demo"
  fi
done

echo
echo "Sync complete."
echo
echo "Note:"
echo "  Runtime files such as data/, staging/, .env, and .env.example were left untouched."

#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WORKSPACE_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
ENGINE_ROOT="$WORKSPACE_ROOT/simply-connect"
SC_ADMIN_BIN="$ENGINE_ROOT/.venv/bin/sc-admin"

usage() {
  cat <<EOF
Usage:
  $(basename "$0") <domain> <target-dir>

Examples:
  $(basename "$0") minpaku /path/to/deployments/minpaku
  $(basename "$0") super-landlord /path/to/deployments/super-landlord
  $(basename "$0") legal-contracts /path/to/deployments/legal-contracts

What it does:
  1. Creates the target deployment directory
  2. Runs sc-admin init from the installed simply-connect engine
  3. Adds a reference .env.example if one does not already exist
  4. Reminds you how to sync template-managed files from simply-connect-domains
  5. Prints next steps
EOF
}

if [[ $# -ne 2 ]]; then
  usage
  exit 1
fi

DOMAIN="$1"
TARGET_DIR="$2"

if [[ ! -x "$SC_ADMIN_BIN" ]]; then
  echo "Error: sc-admin not found at $SC_ADMIN_BIN"
  echo "Install the engine first:"
  echo "  cd $ENGINE_ROOT"
  echo "  python3 -m venv .venv"
  echo "  source .venv/bin/activate"
  echo "  pip install -e ."
  exit 1
fi

mkdir -p "$TARGET_DIR"

echo "Bootstrapping deployment..."
echo "  Domain: $DOMAIN"
echo "  Target: $TARGET_DIR"
echo

"$SC_ADMIN_BIN" --data-dir "$TARGET_DIR" init "$DOMAIN"

ENV_EXAMPLE="$TARGET_DIR/.env.example"
if [[ ! -f "$ENV_EXAMPLE" ]]; then
  cat > "$ENV_EXAMPLE" <<EOF
# simply-connect environment reference
#
# Copy to .env and fill in the values you need for this deployment.

# Runtime for \`sc\`.
# Options:
#   sdk       - in-process runtime; requires ANTHROPIC_API_KEY
#   cli       - \`claude -p\` subprocess runtime
#   claude    - alias for \`cli\`
#   kilo      - \`kilo -p\` subprocess runtime
#   opencode  - \`opencode -p\` subprocess runtime
SC_CLAUDE_RUNTIME=opencode

# Document parser for \`sc-admin ingest\`.
# Options:
#   claude   - Claude vision parsing; requires ANTHROPIC_API_KEY
#   docling  - local parsing; no API key required
SC_DOCUMENT_PARSER=docling

# Optional Claude API key.
# Required if:
# - SC_CLAUDE_RUNTIME=sdk
# - SC_DOCUMENT_PARSER=claude
ANTHROPIC_API_KEY=

# Optional Telegram relay settings.
SC_TELEGRAM_BOT_TOKEN=
SC_TELEGRAM_ALLOWED_USERS=

# Optional override for the deployment data directory.
SC_DATA_DIR=

# Add domain-specific values below.
# For example, Minpaku-style deployments usually need:
# MINPAKU_API_URL=http://localhost:8000
# MINPAKU_BASE_URL=
# MINPAKU_API_KEY=replace-me
# MINPAKU_HOST_ID=
# MINPAKU_DEFAULT_HOST_ID=
EOF
fi

echo
echo "Bootstrap complete."
echo
echo "Recommended next steps:"
echo "  1. Sync canonical template-managed files if this deployment will track simply-connect-domains:"
echo "     $SCRIPT_DIR/sync_from_canonical.sh"
echo "  2. Edit $TARGET_DIR/.env (or copy from $ENV_EXAMPLE)"
echo "  3. Run framework intake/review if you have seed files:"
echo "     $SC_ADMIN_BIN --data-dir $TARGET_DIR intake"
echo "     $SC_ADMIN_BIN --data-dir $TARGET_DIR review"
echo "  4. Start the domain session:"
echo "     $WORKSPACE_ROOT/simply-connect/.venv/bin/sc --data-dir $TARGET_DIR --role operator"
echo
echo "For Minpaku-like domains, verify live config with:"
echo "  $WORKSPACE_ROOT/simply-connect/.venv/bin/sc --data-dir $TARGET_DIR --role operator"
echo "  /starter"

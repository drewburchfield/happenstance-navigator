#!/usr/bin/env bash
# SessionStart hook: the bundled MCP server needs nothing local (OAuth on first use).
# Report what the shell-script fallback would still need.
set -euo pipefail

cat > /dev/null  # Consume stdin

missing=()

if [[ -z "${HAPPENSTANCE_API_KEY:-}" ]]; then
  missing+=("HAPPENSTANCE_API_KEY (get a key at https://happenstance.ai/settings/api)")
fi

if ! command -v curl &>/dev/null; then
  missing+=("curl")
fi

if ! command -v jq &>/dev/null; then
  missing+=("jq (install: brew install jq)")
fi

if ! command -v bc &>/dev/null; then
  missing+=("bc (used for credit checks)")
fi

if [[ ${#missing[@]} -gt 0 ]]; then
  echo "happenstance: MCP server bundled. The shell fallback also needs:"
  for msg in "${missing[@]}"; do
    echo "  - $msg"
  done
  # Hooks must exit 0 to avoid blocking the session; notes only
  exit 0
fi

echo "happenstance: Ready (MCP server bundled; shell fallback has API key, curl, jq, bc)"
exit 0

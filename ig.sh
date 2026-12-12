#!/usr/bin/env bash
set -Eeuo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
CLI_SCRIPT="$SCRIPT_DIR/ig-cli.sh"

if [[ ! -f "$CLI_SCRIPT" ]]; then
  printf 'Error: required CLI script was not found: %s\n' "$CLI_SCRIPT" >&2
  exit 1
fi

# Use Bash explicitly so the launcher works even if ig-cli.sh lacks its own
# executable bit on a manually copied checkout.
exec bash "$CLI_SCRIPT" "$@"

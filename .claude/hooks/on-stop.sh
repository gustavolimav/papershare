#!/usr/bin/env bash
# Stop hook: only acts in Claude Code remote sessions. Runs scripts/check.sh and,
# on failure, prints the output to stderr and exits 2 so Claude keeps working.
# Exit 0 lets it finish; after 3 failed attempts it gives up (exit 0) to avoid loops.
set -uo pipefail

if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

root="${CLAUDE_PROJECT_DIR:-$(cd "$(dirname "$0")/../.." && pwd)}"
counter="${TMPDIR:-/tmp}/papershare-stop-hook-$(printf '%s' "$root" | cksum | cut -d' ' -f1)"
attempts=0
[ -f "$counter" ] && attempts=$(cat "$counter" 2>/dev/null || echo 0)

if [ "$attempts" -ge 3 ]; then
  rm -f "$counter"
  exit 0
fi

if output=$(cd "$root" && bash scripts/check.sh 2>&1); then
  rm -f "$counter"
  exit 0
fi

echo $((attempts + 1)) > "$counter"
printf '%s\n' "$output" | tail -n 80 >&2
echo "scripts/check.sh falhou (tentativa $((attempts + 1)) de 3). Corrija e tente de novo." >&2
exit 2

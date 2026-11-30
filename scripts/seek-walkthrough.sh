#!/usr/bin/env bash
# The other half of the handshake, for flow-trail's installer.
#
#   bash scripts/seek-walkthrough.sh [--dry-run] [project-dir]
#
# flow-trail's install.sh runs one test after its own four steps:
#
#   if [ -f "$ROOT/walkthrough/journey.md" ]; then
#     bash "$SKILL_DIR/scripts/seek-walkthrough.sh" "$ROOT"
#   else
#     printf '  seek     no walkthrough here; the pointer is the only hook\n'
#   fi
#
# This script does the flow-trail side of what walkthrough's installer does in the other direction:
# found, it declares the edge and logs one usage row; absent, the caller prints one line and writes
# nothing. Neither product ships the other's folder as a precondition, and neither queues a hook.

set -o pipefail

DRY=0
ROOT="$PWD"
for arg in "$@"; do
  case "$arg" in
    --dry-run) DRY=1 ;;
    -h|--help) sed -n '2,12p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
    -*) printf 'unknown flag: %s\n' "$arg" >&2; exit 2 ;;
    *) ROOT="$arg" ;;
  esac
done

ROOT=$(cd "$ROOT" 2>/dev/null && pwd -P) || { printf 'no such directory: %s\n' "$ROOT" >&2; exit 2; }
JOURNEY="$ROOT/walkthrough/journey.md"
USAGE="$ROOT/flow-trail/usage.md"

if [ ! -f "$JOURNEY" ]; then
  printf '  seek     no walkthrough here; the pointer is the only hook\n'
  exit 0
fi
if [ ! -f "$USAGE" ]; then
  printf '  seek     walkthrough/ found but flow-trail/usage.md is missing; run flow-trail install first\n'
  exit 0
fi

# Nothing to write into the journey: the edge is a sentence read by a session, and the journey keeps
# needs. The one durable trace is the usage row, because a card that closes is when review is due.
# The row's ref names this side, so the two directions never mistake each other for a duplicate.
if grep -qF 'test:walkthrough/journey.md' "$USAGE"; then
  printf '  seek     walkthrough/ found (edge already declared, no second row)\n'
  exit 0
fi
if [ "$DRY" -eq 1 ]; then
  printf '  seek     walkthrough/ found (would log one usage row)\n'
  exit 0
fi

printf '| %s | %s | %s | %s | %s | %s | %s |\n' "$(date -u +%Y-%m-%d)" "walkthrough-trigger" "F3" \
  "applied" "hook" "test:walkthrough/journey.md" \
  "flow-trail's install found walkthrough and joined the pair, so a closing card now owes a review" \
  >> "$USAGE"
printf '  seek     walkthrough/ found (one row in flow-trail/usage.md; card.close now owes a review)\n'

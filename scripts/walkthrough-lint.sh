#!/usr/bin/env bash
# walkthrough lint — structural checks over a walkthrough/ folder.
#
#   bash walkthrough-lint.sh [root]      # default: walkthrough
#
# It reports; it gates nothing. Exit 0 when there are no errors.
# Every rule here is a grep or a test -f. A rule that cannot be written as one does not belong
# here — it belongs to the person reading the record.
#
# What it cannot check, and does not pretend to: whether a need is true, whether a qualitative
# outcome was met, or whether an open question should be answered.

set -uo pipefail

ROOT="${1:-walkthrough}"
SCRIPT_DIR=$(cd "$(dirname "$0")" && pwd)
SKILL_DIR=$(cd "$SCRIPT_DIR/.." && pwd -P)
JOURNEY="$ROOT/journey.md"
RULES="$ROOT/rules/journey.md"

errors=0
warnings=0

err() { printf 'error   %s\n' "$*"; errors=$((errors + 1)); }
warn() { printf 'warning %s\n' "$*"; warnings=$((warnings + 1)); }

if [ ! -d "$ROOT" ]; then
  printf '%s/ not found — nothing to check\n' "$ROOT"
  exit 0
fi

[ -f "$ROOT/AGENTS.md" ] || err "$ROOT/AGENTS.md is missing"
[ -f "$JOURNEY" ] || { err "$JOURNEY is missing"; printf '\n%d error, %d warning\n' "$errors" "$warnings"; exit 1; }
[ -f "$RULES" ] || err "$RULES is missing"
[ -d "$ROOT/decisions" ] || warn "$ROOT/decisions/ is missing; a refusal has nowhere to go"

# --- ids -------------------------------------------------------------------
ids=$(grep -oE '^### US-[0-9]+' "$JOURNEY" | grep -oE '[0-9]+' || true)
total=$(printf '%s\n' "$ids" | grep -c . || true)
unique=$(printf '%s\n' "$ids" | sort -u | grep -c . || true)

if [ "$total" -gt 0 ] && [ "$total" -ne "$unique" ]; then
  dup=$(printf '%s\n' "$ids" | sort | uniq -d | tr '\n' ' ')
  err "two needs share an id: US-$dup—an id is assigned once"
fi

prev=0
for id in $ids; do
  if [ "$id" -le "$prev" ]; then
    err "US-$id comes after US-$prev; ids rise in the order the needs appear"
    break
  fi
  prev=$id
done

# --- needs with nothing -----------------------------------------------------
# A need is accountable when it has an outcome, a status, or a refusal. A heading and prose is a
# draft, and a draft is allowed — so this is a warning, not an error.
blank="$ROOT/.lint-blank"
: > "$blank"
awk -v out="$blank" '
  /^### US-[0-9]+/ { if (id != "" && body !~ /@(when|then|todo|refuse)/) print id; id = $2; body = ""; next }
  id != "" { body = body "\n" $0 }
  END { if (id != "" && body !~ /@(when|then|todo|refuse)/) print id }
' "$JOURNEY" >> "$blank"
while read -r id; do
  [ -n "$id" ] && warn "$id has no @when, @then, @todo or @refuse — a draft, fine to keep, worth a question"
done < "$blank"
rm -f "$blank"

# --- markers -----------------------------------------------------------------
unknown=$(grep -oE '^@[a-z]+' "$JOURNEY" | sort -u |
  grep -vE '^@(person|state|when|then|source|open|todo|refuse)$' | tr '\n' ' ' || true)
[ -n "$unknown" ] && err "unknown marker(s): $unknown—the eight are in $RULES"

# --- the copy is the product --------------------------------------------------
if [ -d "$SKILL_DIR/templates" ]; then
  for f in AGENTS.md journey.md rules/journey.md; do
    t="$SKILL_DIR/templates/$f"
    c="$ROOT/$f"
    [ -f "$t" ] && [ -f "$c" ] || continue
    if [ "$f" = "journey.md" ]; then continue; fi
    cmp -s "$t" "$c" || warn "$ROOT/$f differs from templates/$f; a consumer's copy is drifting"
  done
fi

# --- what the record holds ----------------------------------------------------
stories=$(grep -c '^### US-' "$JOURNEY" || true)
open=$(grep -c '^@open' "$JOURNEY" || true)
sources=$(grep -c '^@source' "$JOURNEY" || true)
todo=$(grep -c '^@todo' "$JOURNEY" || true)
refused=$(grep -c '^@refuse' "$JOURNEY" || true)
decisions=$(find "$ROOT/decisions" -name '*.md' 2>/dev/null | wc -l | tr -d ' ')

printf '\n  needs %s · open %s · sources %s · todo %s · refused %s · decisions %s\n' \
  "$stories" "$open" "$sources" "$todo" "$refused" "$decisions"
printf '  %d error, %d warning\n' "$errors" "$warnings"

[ "$errors" -eq 0 ]

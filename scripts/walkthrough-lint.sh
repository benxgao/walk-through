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

# --- a need that moved without a card or a decision -----------------------------
# The one silent change this can name: journey.md differs from HEAD, and neither a card nor a decision
# names the need that moved. It never says which card should have owned it; that is judgement, and the
# line it prints is a question for the owner, not a patch.
if [ -f "$JOURNEY" ] && command -v git >/dev/null 2>&1 &&
   git -C "$ROOT" rev-parse --git-dir >/dev/null 2>&1; then
  # -C "$ROOT" scopes every git call to the folder, so the path is its basename, not the repo's.
  rel="journey.md"
  # An untracked journey.md is all-new, so no existing need moved and there is nothing to report.
  if git -C "$ROOT" ls-files --error-unmatch -- "$rel" >/dev/null 2>&1; then
    moved=$(git -C "$ROOT" diff --unified=0 HEAD -- "$rel" 2>/dev/null |
      grep -E '^[+-]{1}### US-[0-9]+' | grep -oE 'US-[0-9]+' | sort -u | paste -sd'|' - || true)
    if [ -n "$moved" ]; then
      receipt=0
      for card in "$ROOT"/../flow-trail/*/*/README.md; do
        [ -f "$card" ] && grep -qsE "$moved" "$card" && { receipt=1; break; }
      done
      if [ "$receipt" -eq 0 ]; then
        for f in "$ROOT"/decisions/*.md; do
          [ -f "$f" ] && grep -qsE "$moved" "$f" && { receipt=1; break; }
        done
      fi
      if [ "$receipt" -eq 0 ]; then
        warn "journey.md changed ($(printf '%s' "$moved" | tr '|' ' ')) with no card or decision naming it"
      fi
    fi
  fi
elif [ -f "$JOURNEY" ]; then
  printf 'note    nogit — the silent-change rule needs a repository and a git binary\n'
fi

# --- markers -----------------------------------------------------------------
unknown=$(grep -oE '^@[a-z]+' "$JOURNEY" | sort -u |
  grep -vE '^@(person|state|when|then|source|open|todo|refuse|ship|plan)$' | tr '\n' ' ' || true)
[ -n "$unknown" ] && err "unknown marker(s): $unknown—the ten are in $RULES"

# --- the copy is the product --------------------------------------------------
if [ -d "$SKILL_DIR/templates" ]; then
  for f in AGENTS.md journey.md rules/journey.md; do
    t="$SKILL_DIR/templates/$f"
    c="$ROOT/$f"
    [ -f "$t" ] && [ -f "$c" ] || continue
    if [ "$f" = "journey.md" ]; then continue; fi
    # One drift is the design: the install joins the pair by uncommenting the edge in AGENTS.md, so the
    # template is read as if it were joined. Anything beyond those two comment characters still warns.
    joined=0
    if [ "$f" = "AGENTS.md" ] && grep -qsE '^flow-trail@card\.close' "$c" &&
       ! grep -qsE '^flow-trail@card\.close' "$t"; then
      joined=1
      diff -q <(sed -e 's/^<!-- flow-trail@card\.close/flow-trail@card.close/' \
                    -e 's/^change, or did it change none? A `none` belongs in `decisions\/`\. -->$/change, or did it change none? A `none` belongs in `decisions\/`./' "$t") \
                "$c" >/dev/null 2>&1 && continue
    fi
    cmp -s "$t" "$c" && continue
    # Matched by byte, not by mtime: `cp` stamps the copy with the time it was copied, so a stale copy
    # looks new. If the copy's bytes are a shipped template's bytes and the template has moved on since
    # that release, the copy fell behind and says which one (journey US-26).
    newer=""
    if git -C "$SKILL_DIR" rev-parse --git-dir >/dev/null 2>&1; then
      seen=$(git -C "$SKILL_DIR" hash-object "$c" 2>/dev/null || true)
      for tag in $(git -C "$SKILL_DIR" tag --sort=-creatordate 2>/dev/null); do
        base=$(git -C "$SKILL_DIR" rev-parse "${tag}:templates/$f" 2>/dev/null || true)
        [ "$base" = "$seen" ] || continue
        if ! git -C "$SKILL_DIR" diff --quiet "$tag" HEAD -- "templates/$f" 2>/dev/null; then
          newer="; it is the $tag text and templates/$f has changed since"
        fi
        break
      done
    fi
    if [ "$joined" -eq 1 ]; then
      warn "$ROOT/$f differs from templates/$f beyond the joined edge$newer"
    else
      warn "$ROOT/$f differs from templates/$f; a consumer's copy is drifting$newer"
    fi
  done
fi

# --- what the record holds ----------------------------------------------------
stories=$(grep -c '^### US-' "$JOURNEY" || true)
open=$(grep -c '^@open' "$JOURNEY" || true)
sources=$(grep -c '^@source' "$JOURNEY" || true)
todo=$(grep -c '^@todo' "$JOURNEY" || true)
refused=$(grep -c '^@refuse' "$JOURNEY" || true)
shipped=$(grep -c '^@ship' "$JOURNEY" || true)
planned=$(grep -c '^@plan' "$JOURNEY" || true)
decisions=$(find "$ROOT/decisions" -name '*.md' 2>/dev/null | wc -l | tr -d ' ')

printf '\n  needs %s · shipped %s · planned %s · open %s · sources %s · todo %s · refused %s · decisions %s\n' \
  "$stories" "$shipped" "$planned" "$open" "$sources" "$todo" "$refused" "$decisions"
printf '  %d error, %d warning\n' "$errors" "$warnings"

[ "$errors" -eq 0 ]

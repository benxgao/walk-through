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

# One ID space, one or more files. A second volume past ~20 needs is allowed and is read here, so
# a need can never hold two meanings across the pair (rules/journey.md § Roadmap).
VOLUMES=("$JOURNEY")
[ -f "$ROOT/journey-2.md" ] && VOLUMES+=("$ROOT/journey-2.md")

errors=0
warnings=0

err() { printf 'error   %s\n' "$*"; errors=$((errors + 1)); }
warn() { printf 'warning %s\n' "$*"; warnings=$((warnings + 1)); }

TMP=$(mktemp -t walkthrough-lint) || exit 1
trap 'rm -f "$TMP" "$TMP".*' EXIT

if [ ! -d "$ROOT" ]; then
  printf '%s/ not found — nothing to check\n' "$ROOT"
  exit 0
fi

[ -f "$ROOT/AGENTS.md" ] || err "$ROOT/AGENTS.md is missing"
[ -f "$JOURNEY" ] || { err "$JOURNEY is missing"; printf '\n%d error, %d warning\n' "$errors" "$warnings"; exit 1; }
[ -f "$RULES" ] || err "$RULES is missing"
[ -f "$ROOT/persona.md" ] || warn "$ROOT/persona.md is missing; persona requests have no starting shape"
[ -f "$ROOT/roadmap.md" ] || warn "$ROOT/roadmap.md is missing; delivery roadmap requests have no starting shape"
for f in writing.md checking.md bootstrap.md persona.md roadmap.md; do
  [ -f "$ROOT/rules/$f" ] ||
    warn "$ROOT/rules/$f is missing; the load table in AGENTS.md names a page that is not here"
done
[ -d "$ROOT/decisions" ] || warn "$ROOT/decisions/ is missing; a refusal has nowhere to go"

# --- ids -------------------------------------------------------------------
# Read every volume into one list, then check duplicates across the pair and rising order in each.
: > "$TMP.ids"
for f in "${VOLUMES[@]}"; do
  grep -oE '^### US-[0-9]+' "$f" | grep -oE '[0-9]+' >> "$TMP.ids" || true
done
total=$(grep -c . "$TMP.ids" || true)
unique=$(sort -u "$TMP.ids" | grep -c . || true)

if [ "$total" -gt 0 ] && [ "$total" -ne "$unique" ]; then
  dup=$(sort "$TMP.ids" | uniq -d | tr '\n' ' ')
  err "two needs share an id: US-${dup}—an id is assigned once, in one ID space across every volume"
fi

for f in "${VOLUMES[@]}"; do
  prev=0
  for id in $(grep -oE '^### US-[0-9]+' "$f" | grep -oE '[0-9]+' || true); do
    if [ "$id" -le "$prev" ]; then
      err "US-$id comes after US-$prev in $(basename "$f"); ids rise in the order the needs appear"
      break
    fi
    prev=$id
  done
done

# --- needs with nothing -----------------------------------------------------
# A need is accountable when it has an outcome, a status, or a refusal. A heading and prose is a
# draft, and a draft is allowed — so this is a warning, not an error.
# The marker must begin the line: prose that mentions `@refuse` is not a refusal, and a block quote
# that shows a marker is an example.
: > "$TMP.needs"
for f in "${VOLUMES[@]}"; do
  awk -v v="$(basename "$f")" '
    function emit() {
      if (id == "") return
      if (!status)  print v "\t" id "\tblank"
      if (!placed)  print v "\t" id "\tunplaced"
      if (refused)  print v "\t" id "\trefused"
      if (plan_next && plan_later) print v "\t" id "\tambiguous_plan"
    }
    /^### US-[0-9]+/ { emit(); id = $2; status = 0; placed = 0; refused = 0; plan_next = 0; plan_later = 0; next }
    id != "" && /^@(when|then|todo|refuse)([ \t]|$)/ { status = 1 }
    id != "" && /^@(ship|plan_next|plan_later|refuse)([ \t]|$)/ { placed = 1 }
    id != "" && /^@plan_next([ \t]|$)/            { plan_next = 1 }
    id != "" && /^@plan_later([ \t]|$)/           { plan_later = 1 }
    id != "" && /^@refuse([ \t]|$)/                { refused = 1 }
    END { emit() }
  ' "$f" >> "$TMP.needs"
done
while IFS=$'\t' read -r v id what; do
  case "$what" in
    blank) warn "$id has no @when, @then, @todo or @refuse — a draft, fine to keep, worth a question" ;;
    ambiguous_plan) err "$id has both @plan_next and @plan_later — choose one plan horizon" ;;
  esac
done < "$TMP.needs"
unplaced=$(grep -c 'unplaced$' "$TMP.needs" || true)
# A refusal is counted on the need, not on the marker: two reasons for one need is one refusal.
refused=$(grep -c 'refused$' "$TMP.needs" || true)

# --- a need that moved or changed its promise without a receipt ---------------
# Two silent changes: a need heading that moved, and a @then or @ship rewritten under an unchanged
# heading. Neither is wrong; both are invisible in a diff a week later. The receipt is a card, a
# decision, or the tag a commit message carries.
promises() {
  awk '/^### US-[0-9]+/ { id = $2; next }
       id != "" && /^@then/ { print id " | " $0; next }
       id != "" && /^@ship/ {
         # The claim is the release; an anchor or a trailing clause is how it is cited.
         line = $0; sub(/ :: .*/, "", line); sub(/ — .*/, "", line)
         print id " | " line
       }' "$1"
}

report_change() {
  local ids="$1" rel="$2" what="$3" card f msg receipt id
  receipt=0
  for card in "$ROOT"/../flow-trail/*/*/README.md "$ROOT"/decisions/*.md; do
    [ -f "$card" ] && grep -qsE "$ids" "$card" && { receipt=1; break; }
  done
  if [ "$receipt" -eq 0 ]; then
    msg=$(git -C "$ROOT" log -1 --format=%B 2>/dev/null || true)
    if [ -n "$msg" ]; then
      for id in $(printf '%s' "$ids" | tr '|' ' '); do
        printf '%s' "$msg" | grep -qE "\[need:(none|$id)\]" && { receipt=1; break; }
      done
    fi
  fi
  [ "$receipt" -eq 1 ] && return 0
  warn "$rel — $(printf '%s' "$ids" | tr '|' ' ') $what; no card, no decision and no [need:] tag says why"
}

if command -v git >/dev/null 2>&1 && git -C "$ROOT" rev-parse --git-dir >/dev/null 2>&1; then
  for f in "${VOLUMES[@]}"; do
    rel=$(basename "$f")
    # An untracked volume is all-new, so no existing need moved and there is nothing to report.
    git -C "$ROOT" ls-files --error-unmatch -- "$rel" >/dev/null 2>&1 || continue
    # -C "$ROOT" scopes every git call to the folder, so the path is its basename, not the repo's.
    base="HEAD"
    if [ -z "$(git -C "$ROOT" status --porcelain -- "$rel" 2>/dev/null)" ]; then
      git -C "$ROOT" rev-parse --verify -q "HEAD^" >/dev/null 2>&1 && base="HEAD^"
    fi
    # git diff --unified=0 HEAD is the pending half of this rule; HEAD^ is the commit that landed.
    git -C "$ROOT" diff --unified=0 "$base" -- "$rel" > "$TMP.diff" 2>/dev/null || continue

    # The ID space on both sides. A brand-new need is neither moved nor rewritten: adding one is the
    # normal result of a pass, and it needs no receipt. Everything below is filtered by these two.
    : > "$TMP.old.ids"
    if git -C "$ROOT" cat-file -e "$base:./$rel" 2>/dev/null; then
      git -C "$ROOT" show "$base:./$rel" > "$TMP.old" 2>/dev/null || true
      grep -oE '^### US-[0-9]+' "$TMP.old" | grep -oE '[0-9]+' | sort -u > "$TMP.old.ids"
    fi
    grep -oE '^### US-[0-9]+' "$f" | grep -oE '[0-9]+' | sort -u > "$TMP.new.ids"

    touched=$(grep -E '^[+-]{1}### US-[0-9]+' "$TMP.diff" | grep -oE 'US-[0-9]+' | sort -u || true)
    moved=""
    removed=""
    for id in $(printf '%s\n' "$touched" | grep -oE '[0-9]+'); do
      grep -qx "$id" "$TMP.old.ids" || continue
      if grep -qx "$id" "$TMP.new.ids"; then moved="$moved US-$id"; else removed="$removed US-$id"; fi
    done
    [ -n "$moved" ] && report_change "$(printf '%s\n' $moved | paste -sd'|' -)" "$rel" "moved"
    [ -n "$removed" ] && report_change "$(printf '%s\n' $removed | paste -sd'|' -)" "$rel" "is gone"

    if [ -s "$TMP.old.ids" ]; then
      promises "$TMP.old" > "$TMP.old.p"
      promises "$f" > "$TMP.new.p"
      rewritten=""
      for id in $(diff "$TMP.old.p" "$TMP.new.p" 2>/dev/null | grep -E '^[<>]' |
                    sed -E 's/^[<>] (US-[0-9]+).*/\1/' | sort -u); do
        grep -qx "${id#US-}" "$TMP.old.ids" && grep -qx "${id#US-}" "$TMP.new.ids" &&
          rewritten="$rewritten $id"
      done
      [ -n "$rewritten" ] &&
        report_change "$(printf '%s\n' $rewritten | paste -sd'|' -)" "$rel" "changed a @then or a @ship"
    fi
  done
else
  [ -f "$JOURNEY" ] &&
    printf 'note    nogit — the silent-change rule needs a repository and a git binary\n'
fi

# --- markers -----------------------------------------------------------------
# Every volume is read as one record: a marker, an @ask, an @open or an anchor in journey-2.md
# counts exactly as one in journey.md does.
count_in_volumes() { cat "${VOLUMES[@]}" | grep -cE "$1" || true; }

unknown=$(grep -hoE '^@[a-z_]+' "${VOLUMES[@]}" | sort -u |
  grep -vE '^@(person|state|when|then|source|open|ask|todo|refuse|reopen|ship|plan_next|plan_later)$' |
  tr '\n' ' ' || true)
[ -n "$unknown" ] && err "unknown marker(s): $unknown—the markers are in $RULES"

# @ask says who is blocking: a person decides, a command verifies. There is no third answer.
bad_ask=$(grep -hE '^@ask' "${VOLUMES[@]}" | grep -vcE '^@ask[[:space:]]+(decide|verify)[[:space:]]*$' || true)
[ "${bad_ask:-0}" -gt 0 ] && err "$bad_ask @ask line(s) name neither decide nor verify"

open=$(count_in_volumes '^@open')
asks=$(count_in_volumes '^@ask')
ask_decide=$(count_in_volumes '^@ask[[:space:]]+decide')
ask_verify=$(count_in_volumes '^@ask[[:space:]]+verify')
if [ "${open:-0}" -ne "${asks:-0}" ]; then
  warn "$open open question(s) and $asks @ask line(s) — one @ask per @open, or the next review triages the wrong list"
fi

shipped=$(count_in_volumes '^@ship')
plan_next=$(count_in_volumes '^@plan_next[[:space:]]')
plan_later=$(count_in_volumes '^@plan_later[[:space:]]')
planned=$((plan_next + plan_later))

# --- an anchor a person can re-check -----------------------------------------
# @ship names a release, a path and a string still in that file. The tag is matched for presence,
# not for meaning: a string that survived a refactor says the claim still has somewhere to point.
# A path is read from the project the folder sits in, not from wherever the reader is standing.
PROJ=$(cd "$(dirname "$ROOT")" 2>/dev/null && pwd)
PROJ=${PROJ:-.}
: > "$TMP.ship"
for f in "${VOLUMES[@]}"; do
  awk '/^@ship/ { print NR "\t" $0 }' "$f" >> "$TMP.ship"
done
pending=0
unanchored=0
while IFS=$'\t' read -r ln line; do
  [ -n "$line" ] || continue
  case "$line" in
    *"::"*) ;;
    *) unanchored=$((unanchored + 1)) ;;
  esac
done < "$TMP.ship"
[ "$unanchored" -gt 0 ] &&
  warn "$unanchored @ship line(s) name a release but no anchor — '@ship <release> :: <path> :: <string>'"

: > "$TMP.anchors"
for f in "${VOLUMES[@]}"; do
  awk -F'::' '/^@ship/ && NF >= 3 {
    p = $2; s = $3
    gsub(/^[ \t]+|[ \t]+$/, "", p); gsub(/^[ \t]+|[ \t]+$/, "", s)
    if (s ~ /^\(anchor pending\)/) { print "pending\t" p; next }
    print p "\t" s
  }' "$f" >> "$TMP.anchors"
done
while IFS=$'\t' read -r path string; do
  [ -n "$path" ] || continue
  if [ "$path" = "pending" ]; then
    pending=$((pending + 1))
    continue
  fi
  if [ ! -f "$PROJ/$path" ]; then
    warn "anchor points at $path, which does not exist in this project"
    continue
  fi
  grep -qsF -- "$string" "$PROJ/$path" ||
    warn "anchor '$string' is no longer in $path — repair it or move the @ship"
done < "$TMP.anchors"

# --- the summary at the top --------------------------------------------------
# Recomputed by the session at the end of a pass, never hand-kept. The IDs are checked strictly,
# because a summary naming a need that does not exist is a wrong answer read first.
if [ "$total" -gt 0 ] && ! grep -qE '^cursor:[[:space:]]*[^[:space:]]' "$JOURNEY"; then
  warn "$JOURNEY has needs but no cursor: value — set it to the date, release and commit of the last pass"
fi
if [ "$total" -eq 0 ]; then
  # An empty record is the state rules/bootstrap.md exists for; the note says so instead of passing silently.
  printf 'note    %s holds no need yet — the bootstrap route or rules/bootstrap.md writes the first one\n' "$JOURNEY"
else
  for f in "${VOLUMES[@]}"; do
    vrel=$(basename "$f")
    if ! grep -qs '^## At a glance' "$f"; then
      err "$vrel has no '## At a glance' block at the top — a reader meets every need and no answer"
      continue
    fi
    awk '/^## At a glance/ { f = 1; next } /^## / { f = 0 } f' "$f" > "$TMP.summary"
    for id in $(grep -oE 'US-[0-9]+' "$TMP.summary" | sort -u || true); do
      grep -qx "${id#US-}" "$TMP.ids" || err "the summary in $vrel names $id, which is not a need in this folder"
    done

    vshipped=$(grep -c '^@ship' "$f" || true)
    vnext=$(grep -c '^@plan_next[[:space:]]' "$f" || true)
    vlater=$(grep -c '^@plan_later[[:space:]]' "$f" || true)
    vplanned=$((vnext + vlater))
    vopen=$(grep -c '^@open' "$f" || true)
    vunplaced=$(awk -F'\t' -v v="$vrel" '$1 == v && $3 == "unplaced"' "$TMP.needs" | grep -c . || true)
    counts="shipped $vshipped / planned $vplanned / unverified $vunplaced / open $vopen"
    grep -qsF -- "$counts" "$TMP.summary" ||
      warn "the summary in $vrel has stale counts — it should read '$counts'"
  done
fi

# --- the copy is the product --------------------------------------------------
# Rule pages are a copy of templates/: a consumer's page that fell behind is a rule that silently
# differs. Persona and roadmap content are deliberately not compared: `persona.md` and `roadmap.md` are
# the project's own wording after they are created from the template. Journey data, decisions/ and
# Timeline.md are also the project's own.
if [ -d "$SKILL_DIR/templates" ]; then
  for t in "$SKILL_DIR"/templates/AGENTS.md "$SKILL_DIR"/templates/rules/*.md; do
    [ -f "$t" ] || continue
    f="${t#"$SKILL_DIR"/templates/}"
    c="$ROOT/$f"
    [ -f "$c" ] || continue
    # One drift is the design: the install joins the pair by uncommenting the edge in AGENTS.md, so
    # the template is read as if it were joined. Anything beyond those two comment characters warns.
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
stories=$total
sources=$(count_in_volumes '^@source')
todo=$(count_in_volumes '^@todo')
rows=$(grep -cE '^\| [0-9]{4}-[0-9]{2}-[0-9]{2} \|' "$ROOT/decisions/README.md" 2>/dev/null || true)
rows=${rows:-0}
if [ "${refused:-0}" -ne "$rows" ]; then
  warn "$refused refused need(s) and $rows row(s) in decisions/README.md — the index drifted from the needs"
fi

printf '\n  needs %s · shipped %s · planned %s (next %s, later %s) · unplaced %s · open %s (decide %s, verify %s)\n' \
  "$stories" "${shipped:-0}" "${planned:-0}" "${plan_next:-0}" "${plan_later:-0}" "${unplaced:-0}" "${open:-0}" "${ask_decide:-0}" "${ask_verify:-0}"
printf '  sources %s · todo %s · refused %s · decision rows %s · anchored %s, pending %s\n' \
  "${sources:-0}" "${todo:-0}" "${refused:-0}" "$rows" "$(( ${shipped:-0} - unanchored ))" "$pending"
printf '  %d error, %d warning\n' "$errors" "$warnings"

[ "$errors" -eq 0 ]

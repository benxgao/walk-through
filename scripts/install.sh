#!/usr/bin/env bash
# One command that makes walkthrough work in a repository, and the one that upgrades it.
#
#   bash <this-skill>/scripts/install.sh [--dry-run] [--relink] [project-dir]
#
# Four steps, each skipped when it is already done:
#   1. Link this skill into every harness skills folder the machine has.
#   2. Append the pointer to AGENTS.md, and to CLAUDE.md / GEMINI.md when they exist.
#   3. Keep the skill's own source out of git, via .gitignore.
#   4. Create walkthrough/ from templates/, plus walkthrough/decisions/. A page that already exists
#      is replaced only when its bytes equal a template for that path at some release tag — an
#      untouched copy from an older release. Anything the project edited is kept.
#
# It writes Markdown and two lines of .gitignore. No package manager, no manifest, no runner.
# Idempotent: a second run reports the same state and writes nothing. A folder where a link
# should be is left alone unless --relink is given; that is the only step here that deletes.

set -o pipefail

DRY=0
RELINK=0
ROOT="$PWD"

usage() {
  awk 'NR > 1 { if ($0 !~ /^#/) exit; sub(/^# ?/, ""); print }' "$0"
}

for arg in "$@"; do
  case "$arg" in
    --dry-run) DRY=1 ;;
    --relink|--replace) RELINK=1 ;;
    -h|--help) usage; exit 0 ;;
    -*) printf 'unknown flag: %s\n' "$arg" >&2; exit 2 ;;
    *) ROOT="$arg" ;;
  esac
done

ROOT=$(cd "$ROOT" 2>/dev/null && pwd -P) || {
  printf 'no such directory: %s\n' "$ROOT" >&2
  exit 2
}
SKILL_DIR=$(cd "$(dirname "$0")/.." && pwd -P)
[ -f "$SKILL_DIR/SKILL.md" ] || { printf 'not a walkthrough checkout: %s\n' "$SKILL_DIR" >&2; exit 2; }

# The manifest is the only file that carries a version. An upgrade nobody can name is an
# upgrade nobody can tell from a no-op, so it is printed last.
skill_version() {
  local v
  v=$(sed -n 's/.*"version": *"\([^"]*\)".*/\1/p' "$1/.claude-plugin/plugin.json" 2>/dev/null | head -1)
  printf '%s' "${v:-unknown}"
}
copy_label() {
  if [ "$1" = "unknown" ]; then printf 'copy with no manifest'; else printf '%s copy' "$1"; fi
}
VERSION=$(skill_version "$SKILL_DIR")

LINKED=()
SKIPPED=()
POINTER=()
FOLDER=()
KEPT_FILES=()
UPDATED=()
IGNORE=()

link_skill() {
  local dir="$1" dest="$1/walkthrough" old label
  if [ ! -d "$dir" ]; then
    [ "$DRY" -eq 1 ] && LINKED+=("$dir (would create and link)")
    return 0
  fi
  # A link into a checkout that moved is a broken link: -e is false, -L is true, and ln fails
  # with "file exists". Replacing it is the repair, not an upgrade.
  if [ -L "$dest" ] && [ ! -e "$dest" ]; then
    if [ "$DRY" -eq 1 ]; then
      LINKED+=("$dir (would replace a broken link)")
      return 0
    fi
    rm -f "$dest" && ln -s "$SKILL_DIR" "$dest" &&
      LINKED+=("$dir (replaced a broken link)")
    return 0
  fi
  if [ -L "$dest" ] && [ "$(cd "$dest" 2>/dev/null && pwd -P)" = "$SKILL_DIR" ]; then
    SKIPPED+=("$dir (already linked)")
    return 0
  fi
  if [ -e "$dest" ] && [ "$(cd "$dest" 2>/dev/null && pwd -P)" = "$SKILL_DIR" ]; then
    SKIPPED+=("$dir (this checkout: nothing to replace)")
    return 0
  fi
  if [ -e "$dest" ]; then
    old=$(skill_version "$dest")
    if [ -L "$dest" ]; then
      label="link to $(cd "$dest" 2>/dev/null && pwd -P)"
    else
      label=$(copy_label "$old")
    fi
    if [ "$RELINK" -eq 1 ] && grep -qE '^name:[[:space:]]*walkthrough[[:space:]]*$' "$dest/SKILL.md" 2>/dev/null; then
      if [ "$DRY" -eq 1 ]; then
        LINKED+=("$dir (would replace a $label with a link to $VERSION)")
        return 0
      fi
      rm -rf "$dest" && ln -s "$SKILL_DIR" "$dest" &&
        LINKED+=("$dir (replaced a $label with a link to $VERSION)")
      return 0
    fi
    SKIPPED+=("$dir (a $label, left alone; --relink replaces it with a link to $VERSION)")
    return 0
  fi
  if [ "$DRY" -eq 1 ]; then
    LINKED+=("$dir (would link)")
    return 0
  fi
  if ln -s "$SKILL_DIR" "$dest" 2>/dev/null; then
    LINKED+=("$dir")
  else
    SKIPPED+=("$dir (could not write, check permissions)")
  fi
}

POINTER_TEXT='## Product direction

The product as one person meets it is `walkthrough/journey.md` — what it needs, why, and what is
still undecided. `walkthrough/rules/journey.md` is the format.
Read `walkthrough/AGENTS.md` before adding a need, and after a change a person can see, update
the need it touches; change the journey, not a summary of it.'

add_pointer() {
  local f="$ROOT/$1"
  if [ -f "$f" ] && grep -q 'walkthrough/journey.md' "$f" 2>/dev/null; then
    POINTER+=("$1 (already there)")
    return 0
  fi
  if [ "$DRY" -eq 1 ]; then
    POINTER+=("$1 (would append)")
    return 0
  fi
  [ -s "$f" ] && printf '\n' >> "$f"
  printf '%s\n' "$POINTER_TEXT" >> "$f"
  POINTER+=("$1 (added)")
}

# 1. Links. ~/.agents/skills is the neutral folder; the rest only if the app is here.
[ ! -d "$HOME/.agents/skills" ] && [ "$DRY" -eq 0 ] && mkdir -p "$HOME/.agents/skills"
link_skill "$HOME/.agents/skills"
for app in .claude .codex .copilot .gemini .dsh .workbuddy-ai .codebuddy; do
  [ -d "$HOME/$app" ] || continue
  [ "$DRY" -eq 0 ] && mkdir -p "$HOME/$app/skills"
  link_skill "$HOME/$app/skills"
done

# 2. Pointer. AGENTS.md is read by most harnesses; the rest only if the repo already uses them.
# Copilot is the odd one: a skill link alone leaves the record invisible at session start, so its
# instructions file is a pointer target rather than a new file this script invents.
add_pointer AGENTS.md
for f in CLAUDE.md GEMINI.md .github/copilot-instructions.md; do
  [ -f "$ROOT/$f" ] && add_pointer "$f"
done

# 3. The skill's source is a dependency, not this project's code.
IGNORE=("no git repository here")
if git -C "$ROOT" rev-parse --git-dir >/dev/null 2>&1; then
  IGNORE=()
  for p in .agents/skills .claude/skills; do
    [ -d "$ROOT/$p" ] || [ "$p" = ".agents/skills" ] || continue
    if git -C "$ROOT" check-ignore -q "$p/" 2>/dev/null; then
      IGNORE+=("$p/ (already ignored)")
      continue
    fi
    if [ "$DRY" -eq 1 ]; then
      IGNORE+=("$p/ (would add)")
      continue
    fi
    if ! grep -qs 'Skill installs' "$ROOT/.gitignore" 2>/dev/null; then
      [ -s "$ROOT/.gitignore" ] && printf '\n' >> "$ROOT/.gitignore"
      printf '# Skill installs, if a tool puts one here. Its source is not this project'\''s code.\n' \
        >> "$ROOT/.gitignore"
    fi
    printf '%s/\n' "$p" >> "$ROOT/.gitignore"
    IGNORE+=("$p/ (added)")
  done
fi

SEEK=()
MIGRATION=()

# The pair, in one direction. flow-trail's own installer runs the same test for walkthrough/journey.md
# and writes the mirror of this line; neither script ships the other's folder as a precondition.
seek_flow_trail() {
  local board="$ROOT/flow-trail" readme="$ROOT/flow-trail/README.md" usage="$ROOT/flow-trail/usage.md"
  local body="$ROOT/walkthrough/AGENTS.md" before
  if [ ! -d "$board" ]; then
    SEEK+=("no flow-trail here; the pointer is the only hook")
    return 0
  fi
  # A folder without its README is a half-made board. Hooking it would write into a shape nobody runs.
  if [ ! -f "$readme" ] || [ ! -f "$usage" ]; then
    SEEK+=("flow-trail/ has no README.md or usage.md; not linked, fix it with flow-trail's installer")
    return 0
  fi
  # The edge ships commented out in the template; the uncommented line is what marks the pair joined.
  if grep -qsE '^flow-trail@card\.close' "$body"; then
    SEEK+=("flow-trail/ found (edge already declared, no second row)")
    return 0
  fi
  if [ "$DRY" -eq 1 ]; then
    SEEK+=("flow-trail/ found (would uncomment the edge, would log one usage row)")
    return 0
  fi
  before=$(wc -c < "$body" 2>/dev/null || printf 0)
  # In place, never appended: two Edges sections is the defect this replaced.
  awk '
    /^<!-- flow-trail@card\.close/ { print substr($0, 6); inside = 1; next }
    inside && / -->$/ { print substr($0, 1, length($0) - 4); inside = 0; next }
    { print }
  ' "$body" > "$body.tmp"
  if grep -qsE '^flow-trail@card\.close' "$body.tmp"; then
    mv "$body.tmp" "$body"
  else
    rm -f "$body.tmp"
    SEEK+=("flow-trail/ found but walkthrough/AGENTS.md has no commented edge; nothing joined")
    return 0
  fi
  # Seven cells: an event with no ref is not an event, so the ref names the file the hook wrote.
  if grep -qs 'card.close' "$usage"; then
    SEEK+=("flow-trail/ found (edge declared, the usage row was already there)")
    return 0
  fi
  printf '| %s | %s | %s | %s | %s | %s | %s |\n' "$(date -u +%Y-%m-%d)" "walkthrough-trigger" "F3" \
    "applied" "hook" "test:walkthrough/AGENTS.md" \
    "the first install that found flow-trail uncommented the card.close edge instead of a hand-made one" \
    >> "$usage" 2>/dev/null
  SEEK+=("flow-trail/ found (edge declared in walkthrough/AGENTS.md, one row in flow-trail/usage.md)")
}

plan_migration() {
  local journey="$ROOT/walkthrough/journey.md"
  if [ -f "$journey" ] && grep -qsE '^@plan([[:space:]]|$)' "$journey"; then
    MIGRATION+=("walkthrough/journey.md still uses @plan; choose @plan_next or @plan_later (see docs/install.md)")
  fi
}

# 4. The record. Copy what is missing; replace a page only when it is an untouched release
# template (its bytes equal templates/<path> at some tag). An edited need is the person's, not ours.
# True when the file's bytes equal a template for this path at some release tag.
released_template() {
  local path="$1" file="$2" tag base seen
  git -C "$SKILL_DIR" rev-parse --git-dir >/dev/null 2>&1 || return 1
  seen=$(git -C "$SKILL_DIR" hash-object "$file" 2>/dev/null || true)
  [ -n "$seen" ] || return 1
  for tag in $(git -C "$SKILL_DIR" tag 2>/dev/null); do
    base=$(git -C "$SKILL_DIR" rev-parse "${tag}:templates/$path" 2>/dev/null || true)
    [ -n "$base" ] && [ "$base" = "$seen" ] && return 0
  done
  return 1
}

# An installed AGENTS.md joined to flow-trail carries the edge uncommented. Put the two comment
# markers back so the joined copy can be compared with a release template.
untouched_copy() {
  local path="$1" dest="$2" norm
  released_template "$path" "$dest" && return 0
  [ "$path" = "AGENTS.md" ] || return 1
  grep -qsE '^flow-trail@card\.close' "$dest" || return 1
  norm=$(mktemp -t walkthrough-install) || return 1
  awk '
    /^flow-trail@card\.close/ { print "<!-- " $0; inside = 1; next }
    inside && /change, or did it change none\? A `none` belongs in `decisions\/`\.$/ { print $0 " -->"; inside = 0; next }
    { print }
  ' "$dest" > "$norm"
  released_template "$path" "$norm"
  local rc=$?
  rm -f "$norm"
  return $rc
}

put() {
  local src="$SKILL_DIR/templates/$1" dest="$ROOT/walkthrough/$1"
  if [ -e "$dest" ]; then
    if cmp -s "$src" "$dest"; then
      KEPT_FILES+=("walkthrough/$1 (already there)")
      return 0
    fi
    if untouched_copy "$1" "$dest"; then
      if [ "$DRY" -eq 1 ]; then
        UPDATED+=("walkthrough/$1 (would update)")
        return 0
      fi
      cp "$src" "$dest"
      UPDATED+=("walkthrough/$1 (updated)")
      return 0
    fi
    KEPT_FILES+=("walkthrough/$1 (kept — differs from the template)")
    return 0
  fi
  if [ "$DRY" -eq 1 ]; then
    FOLDER+=("walkthrough/$1 (would add)")
    return 0
  fi
  mkdir -p "$(dirname "$dest")"
  cp "$src" "$dest"
  FOLDER+=("walkthrough/$1 (added)")
}

if [ "$DRY" -eq 0 ]; then
  mkdir -p "$ROOT/walkthrough/decisions" 2>/dev/null
fi
# Every page under templates/ is a page a project receives, in the same place. The list is read from
# the folder rather than written here: a page added to the install must not need a second edit, and a
# page renamed here would be a page that silently stopped landing.
while IFS= read -r page; do put "$page"; done < <(
  cd "$SKILL_DIR/templates" && find . -type f ! -name '.DS_Store' | sed 's|^\./||' | sort
)

printf '\n'
# The seek runs last, so it can report on a record that now exists. It is the only step that looks
# outside walkthrough/, and it writes nothing when flow-trail is absent.
seek_flow_trail
plan_migration
for line in "${LINKED[@]}";    do [ -n "$line" ] && printf '  linked   %s\n' "$line"; done
for line in "${SKIPPED[@]}";   do [ -n "$line" ] && printf '  kept     %s\n' "$line"; done
for line in "${POINTER[@]}";   do [ -n "$line" ] && printf '  pointer  %s\n' "$line"; done
for line in "${IGNORE[@]}";    do [ -n "$line" ] && printf '  ignore   %s\n' "$line"; done
for line in "${KEPT_FILES[@]}"; do [ -n "$line" ] && printf '  kept     %s\n' "$line"; done
for line in "${UPDATED[@]}";    do [ -n "$line" ] && printf '  updated  %s\n' "$line"; done
for line in "${FOLDER[@]}";    do [ -n "$line" ] && printf '  wrote    %s\n' "$line"; done
for line in "${SEEK[@]}";      do [ -n "$line" ] && printf '  seek     %s\n' "$line"; done
for line in "${MIGRATION[@]}"; do [ -n "$line" ] && printf '  migrate  %s\n' "$line"; done

printf '\n  next     keep working — needs are recorded as the work happens, no interview\n'
printf '  read     walkthrough/AGENTS.md, then rules/journey.md, rules/persona.md or rules/roadmap.md for their work\n'
printf '  check    bash %s/scripts/walkthrough-lint.sh %s/walkthrough (optional)\n' "$SKILL_DIR" "$ROOT"
printf '\n  walkthrough %s\n' "$VERSION"

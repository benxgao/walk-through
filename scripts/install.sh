#!/usr/bin/env bash
# One command that makes walkthrough work in a repository, and the one that upgrades it.
#
#   bash <this-skill>/scripts/install.sh [--dry-run] [--relink] [project-dir]
#
# Four steps, each skipped when it is already done:
#   1. Link this skill into every harness skills folder the machine has.
#   2. Append the pointer to AGENTS.md, and to CLAUDE.md / GEMINI.md when they exist.
#   3. Keep the skill's own source out of git, via .gitignore.
#   4. Create walkthrough/ from templates/, plus walkthrough/decisions/.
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
Read `walkthrough/AGENTS.md` before adding a need; change the journey, not a summary of it.'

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

# 2. Pointer. AGENTS.md is read by most harnesses; the other two only if the repo has them.
add_pointer AGENTS.md
for f in CLAUDE.md GEMINI.md; do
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

# 4. The record. Copy only what is missing: an edited need is the person's, not ours.
put() {
  local src="$SKILL_DIR/templates/$1" dest="$ROOT/walkthrough/$1"
  if [ -e "$dest" ]; then
    KEPT_FILES+=("walkthrough/$1 (already there)")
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
put AGENTS.md
put journey.md
put rules/journey.md

printf '\n'
for line in "${LINKED[@]}";    do [ -n "$line" ] && printf '  linked   %s\n' "$line"; done
for line in "${SKIPPED[@]}";   do [ -n "$line" ] && printf '  kept     %s\n' "$line"; done
for line in "${POINTER[@]}";   do [ -n "$line" ] && printf '  pointer  %s\n' "$line"; done
for line in "${IGNORE[@]}";    do [ -n "$line" ] && printf '  ignore   %s\n' "$line"; done
for line in "${KEPT_FILES[@]}"; do [ -n "$line" ] && printf '  kept     %s\n' "$line"; done
for line in "${FOLDER[@]}";    do [ -n "$line" ] && printf '  wrote    %s\n' "$line"; done

printf '\n  next     say "help me work out what this should do" — one question at a time\n'
printf '  read     walkthrough/AGENTS.md, then walkthrough/rules/journey.md\n'
printf '  check    bash %s/scripts/walkthrough-lint.sh %s/walkthrough (optional)\n' "$SKILL_DIR" "$ROOT"
printf '\n  walkthrough %s\n' "$VERSION"

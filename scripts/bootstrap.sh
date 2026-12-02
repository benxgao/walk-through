#!/usr/bin/env bash
# Installs or upgrades walkthrough at its newest release, detected rather than typed.
#
#   bash bootstrap.sh [--dry-run] [--main] [project-dir]
#
# One ls-remote asks the remote for its newest tag: no API, no token, no version to type. The
# checkout lands in ~/.walkthrough, which is a dependency of the repository and not work in it,
# and then install.sh does the four steps it always does.
#
# The last line is the version read back from the manifest, not the one printed by the tool that
# downloaded it.

set -uo pipefail

DRY=0
MAIN=0
ROOT="$PWD"
URL="https://github.com/benxgao/walk-through"
DEST="$HOME/.walkthrough"

usage() {
  if [ -f "$0" ]; then awk 'NR > 1 { if ($0 !~ /^#/) exit; sub(/^# ?/, ""); print }' "$0"; return; fi
  printf 'bootstrap.sh [--dry-run] [--main] [project-dir]\n'
  printf 'Installs or upgrades walkthrough at its newest release, detected rather than typed.\n'
}

for arg in "$@"; do
  case "$arg" in
    --dry-run) DRY=1 ;;
    --main) MAIN=1 ;;
    -h|--help) usage; exit 0 ;;
    -*) printf 'unknown flag: %s\n' "$arg" >&2; exit 2 ;;
    *) ROOT="$arg" ;;
  esac
done

ROOT=$(cd "$ROOT" 2>/dev/null && pwd -P) || {
  printf 'no such directory: %s\n' "$ROOT" >&2
  exit 2
}

version_at() {
  sed -n 's/.*"version": *"\([^"]*\)".*/\1/p' "$1/.claude-plugin/plugin.json" 2>/dev/null | head -1
}

newest_ref() {
  if [ "$MAIN" -eq 1 ]; then printf 'main\n'; return 0; fi
  git ls-remote --tags --refs "$URL" 2>/dev/null |
    sed -n 's#.*refs/tags/\(v[0-9][0-9.]*\)$#\1#p' |
    sort -V | tail -1
}

REF=$(newest_ref)
if [ -z "${REF:-}" ]; then
  # A repository with no release tag yet still has a branch worth installing; say which one.
  REF="main"
  printf '  note     no release tag found; following main\n'
fi
# The plan says which release it will install; printing it only in the non-dry path leaves the person
# who asked "show me the plan" with no version to check.
[ "$DRY" -eq 1 ] && printf '  release  %s\n' "$REF"

if [ "$DRY" -eq 1 ]; then
  printf '  plan     clone %s at %s into %s, then run its scripts/install.sh in %s\n' "$URL" "$REF" "$DEST" "$ROOT"
  printf '  remote   %s\n' "$(version_at "$DEST" 2>/dev/null || echo 'not installed')"
  exit 0
fi

if [ -d "$DEST/.git" ]; then
  printf '  fetch    %s\n' "$DEST"
  git -C "$DEST" fetch --quiet --tags --force origin || { printf 'fetch failed\n' >&2; exit 2; }
  git -C "$DEST" checkout --quiet "$REF" || { printf 'checkout %s failed\n' "$REF" >&2; exit 2; }
else
  printf '  clone    %s at %s\n' "$URL" "$REF"
  rm -rf "$DEST"
  if ! git clone --quiet --depth 1 --branch "$REF" "$URL" "$DEST" 2>/dev/null; then
    if ! git clone --quiet "$URL" "$DEST"; then
      printf 'clone failed: %s\n' "$URL" >&2
      exit 2
    fi
    git -C "$DEST" checkout --quiet "$REF" || { printf 'checkout %s failed\n' "$REF" >&2; exit 2; }
  fi
fi

bash "$DEST/scripts/install.sh" "$ROOT"

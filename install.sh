#!/usr/bin/env bash
# install.sh -- install or update /story-it in Claude Code (macOS, Linux)
#
#   From a clone:     bash install.sh
#   Without a clone:  curl -fsSL https://raw.githubusercontent.com/sealmindset/story-it/main/install.sh | bash
#   Replace files you changed after installing:  bash install.sh --overwrite
#   Only check (what `/story-it update` runs first; changes nothing):  bash install.sh --check
#     exit 0 every installed file matches the latest, 2 an update is there, 1 the check could not be made
#
# Installs ~/.claude/commands/story-it.md and ~/.claude/story-it-support/ (scripts, references).
# Your own notes in ~/.claude/story-it/ and your stories in ~/stories/ are never read, written, moved or removed here.
set -euo pipefail

REPO="sealmindset/story-it"
CLAUDE="$HOME/.claude"
CMD="$CLAUDE/commands/story-it.md"
SUP="$CLAUDE/story-it-support"
REC="$SUP/INSTALLED"   # sha256 and path (relative to ~/.claude) of every file this installer wrote

# An argument this version does not know (a typo, or a flag from a newer version) is refused, never ignored:
# an ignored --check would install.
for a in "$@"; do
  case "$a" in --overwrite|--check) ;; *) echo "story-it: unknown argument '$a' (known: --overwrite, --check). Nothing was changed." >&2; exit 1 ;; esac
done
overwrite=0
[ "${1:-}" = "--overwrite" ] && overwrite=1
check_only=0
[ "${1:-}" = "--check" ] && check_only=1

die() { echo "story-it: $*" >&2; exit 1; }
sha() { if command -v sha256sum >/dev/null 2>&1; then sha256sum "$1" | cut -d' ' -f1; else shasum -a 256 "$1" | cut -d' ' -f1; fi; }

tmp=""; new=""
trap '[ -n "$tmp" ] && rm -rf "$tmp"; [ -n "$new" ] && rm -rf "$new"; rm -f "$CMD.new.$$"' EXIT

# --- where the files come from: this clone, or a fresh download ---------------------------------------
src=""
self="${BASH_SOURCE[0]:-}"
if [ -n "$self" ] && [ -f "$self" ]; then
  d="$(cd "$(dirname "$self")" && pwd)"
  [ -f "$d/commands/story-it.md" ] && [ -d "$d/support/scripts" ] && src="$d"
fi
if [ -z "$src" ]; then
  tmp="$(mktemp -d)"
  git clone -q --depth 1 "https://github.com/$REPO.git" "$tmp/r" 2>/dev/null \
    || die "could not download https://github.com/$REPO. Check the internet connection. Nothing was changed."
  src="$tmp/r"
fi
ver="$(tr -d '[:space:]' < "$src/VERSION")"

# --- --check: compare what is installed with the latest, file by file, and change nothing -----------
# By content, not only by version number: a file edited after installing, or a release that changed a file
# without a new number, is still a difference.
if [ "$check_only" -eq 1 ]; then
  have="none"; [ -f "$SUP/VERSION" ] && have="$(tr -d '[:space:]' < "$SUP/VERSION")"
  differ=()
  cmp -s "$src/commands/story-it.md" "$CMD" || differ+=("commands/story-it.md")
  cmp -s "$src/VERSION" "$SUP/VERSION" || differ+=("story-it-support/VERSION")
  while IFS= read -r f; do
    rel="${f#"$src/support"/}"
    cmp -s "$f" "$SUP/$rel" || differ+=("story-it-support/$rel")
  done < <(find "$src/support" -type f ! -name '*.pyc' ! -name .DS_Store ! -path '*/__pycache__/*' | LC_ALL=C sort)
  if [ "${#differ[@]}" -eq 0 ]; then
    echo "/story-it $have is up to date: every installed file matches the latest."
    exit 0
  fi
  echo "Update available: installed $have, latest $ver. ${#differ[@]} installed files are missing or differ from the latest:"
  printf '  %s\n' "${differ[@]}"
  if [ "$have" != "none" ] && [ "$have" != "$ver" ] && [ -f "$src/CHANGELOG.md" ]; then
    echo "What is new since $have:"
    awk -v have="$have" '/^## / { if ($2 == have) exit; on = 1 } on' "$src/CHANGELOG.md"
  fi
  exit 2
fi

# --- refuse to overwrite an installed file someone changed --------------------------------------------
# A file is ours to replace when it is what we installed last time (INSTALLED) or already the new file.
recorded() {
  { [ -f "$REC" ] && cat "$REC"; } \
    | awk -v p="$1" '$2 == p { print $1 }'
}
changed=()
check() {   # $1 installed file, $2 its path relative to ~/.claude, $3 the file it would become (may not exist)
  if [ -L "$1" ]; then changed+=("$1 (a link)"); return; fi
  [ -f "$1" ] || return 0
  local h; h="$(sha "$1")"
  [ -f "$3" ] && [ "$h" = "$(sha "$3")" ] && return 0
  [ "$(recorded "$2" | grep -cx "$h")" -gt 0 ] && return 0
  changed+=("$1")
}
check "$CMD" "commands/story-it.md" "$src/commands/story-it.md"
if [ -L "$SUP" ]; then
  changed+=("$SUP (a link)")
elif [ -d "$SUP" ]; then
  while IFS= read -r f; do
    rel="${f#"$SUP"/}"
    [ "$rel" = "INSTALLED" ] && continue
    case "/$rel" in */__pycache__/*|*.pyc|*/.DS_Store) continue ;; esac   # written by Python or the Finder, not by anyone
    if [ "$rel" = "VERSION" ]; then from="$src/VERSION"; else from="$src/support/$rel"; fi
    check "$f" "story-it-support/$rel" "$from"
  done < <(find "$SUP" \( -type f -o -type l \) | LC_ALL=C sort)
fi
if [ "${#changed[@]}" -gt 0 ] && [ "$overwrite" -eq 0 ]; then
  echo "story-it: not installed, because these files were changed or added after it was installed:" >&2
  printf '  %s\n' "${changed[@]}" >&2
  echo "Nothing was changed. Copy them somewhere if you want to keep them, then run: bash install.sh --overwrite" >&2
  exit 1
fi

# --- install: build the new copy beside the old one, then swap it in ---------------------------------
mkdir -p "$CLAUDE/commands"
new="$SUP.new.$$"
rm -rf "$new"
cp -R "$src/support" "$new"
cp "$src/VERSION" "$new/VERSION"
find "$new" -name __pycache__ -type d -prune -exec rm -rf {} +
find "$new" \( -name '*.pyc' -o -name .DS_Store \) -type f -exec rm -f {} +
cp "$src/commands/story-it.md" "$CMD.new.$$"
{
  printf '%s  commands/story-it.md\n' "$(sha "$CMD.new.$$")"
  while IFS= read -r f; do printf '%s  story-it-support/%s\n' "$(sha "$f")" "${f#"$new"/}"; done \
    < <(find "$new" -type f | LC_ALL=C sort)
} > "$new/INSTALLED.tmp"
mv "$new/INSTALLED.tmp" "$new/INSTALLED"
rm -rf "$SUP"
mv "$new" "$SUP"; new=""
mv "$CMD.new.$$" "$CMD"

echo "Installed /story-it $ver: ~/.claude/commands/story-it.md and ~/.claude/story-it-support/ (your notes in ~/.claude/story-it/ and your stories were not touched); restart Claude Code to use it."

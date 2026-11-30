#!/usr/bin/env bash
# Symlink every skill in skills/ into ~/.claude/skills so edits apply without reinstalling.
# Existing entries with the same name are left untouched.
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
target="${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}"
mkdir -p "$target"

for dir in "$root"/skills/*/; do
  [[ -f "$dir/SKILL.md" ]] || continue
  name="$(basename "$dir")"
  dest="$target/$name"
  if [[ -L "$dest" && "$(readlink "$dest")" == "${dir%/}" ]]; then
    echo "ok      $name"
  elif [[ -e "$dest" || -L "$dest" ]]; then
    echo "skip    $name (already exists at $dest)"
  else
    ln -s "${dir%/}" "$dest"
    echo "linked  $name"
  fi
done

#!/usr/bin/env bash
# Symlink every skill in skills/ into ~/.claude/skills and any ~/.claude-*/skills profiles
# so edits apply without reinstalling. Existing entries with the same name are left untouched.
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"

targets=()
if [[ -n "${CLAUDE_SKILLS_DIR:-}" ]]; then
  targets+=("$CLAUDE_SKILLS_DIR")
else
  mkdir -p "$HOME/.claude/skills"
  targets+=("$HOME/.claude/skills")
  for extra in "$HOME"/.claude-*/skills; do
    [[ -d "$extra" && ! -L "$extra" ]] || continue
    targets+=("$extra")
  done
fi

for target in "${targets[@]}"; do
  mkdir -p "$target"
  echo "==> $target"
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
done

#!/usr/bin/env bash
# Check that each skill has a SKILL.md whose frontmatter name matches its folder and has a description.
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
status=0

for dir in "$root"/skills/*/; do
  [[ -d "$dir" ]] || continue
  name="$(basename "$dir")"
  file="$dir/SKILL.md"
  if [[ ! -f "$file" ]]; then
    echo "FAIL $name: missing SKILL.md"; status=1; continue
  fi
  if [[ "$(head -n1 "$file")" != "---" ]]; then
    echo "FAIL $name: SKILL.md must start with --- frontmatter"; status=1; continue
  fi
  front="$(awk 'NR==1{next} /^---$/{exit} {print}' "$file")"
  fm_name="$(printf '%s\n' "$front" | sed -n 's/^name:[[:space:]]*//p' | head -n1)"
  fm_desc="$(printf '%s\n' "$front" | sed -n 's/^description:[[:space:]]*//p' | head -n1)"
  if [[ "$fm_name" != "$name" ]]; then
    echo "FAIL $name: frontmatter name is '$fm_name'"; status=1
  elif [[ -z "$fm_desc" ]]; then
    echo "FAIL $name: missing description"; status=1
  else
    echo "ok   $name"
  fi
done

exit $status

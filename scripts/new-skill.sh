#!/usr/bin/env bash
# Create skills/<name>/SKILL.md from the template.
set -euo pipefail

name="${1:-}"
if [[ -z "$name" ]]; then
  echo "usage: $0 <skill-name>" >&2
  exit 1
fi
if [[ ! "$name" =~ ^[a-z0-9]+(-[a-z0-9]+)*$ ]]; then
  echo "error: name must be lowercase kebab-case" >&2
  exit 1
fi

root="$(cd "$(dirname "$0")/.." && pwd)"
dir="$root/skills/$name"
if [[ -e "$dir" ]]; then
  echo "error: $dir already exists" >&2
  exit 1
fi

mkdir -p "$dir"
sed "s/^name: skill-name$/name: $name/" "$root/template/SKILL.template.md" > "$dir/SKILL.md"
echo "created $dir/SKILL.md"

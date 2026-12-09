#!/usr/bin/env bash
# Builds one Claude.ai-ready ZIP per skill in dist/.
# Each ZIP has the skill folder at its root with only SKILL.md inside.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
mkdir -p "$ROOT/dist"
for dir in "$ROOT"/skills/*/; do
  name="$(basename "$dir")"
  [ -f "$dir/SKILL.md" ] || { echo "skip $name (no SKILL.md)"; continue; }
  rm -f "$ROOT/dist/$name.zip"
  (cd "$ROOT/skills" && zip -q "$ROOT/dist/$name.zip" "$name/SKILL.md")
  echo "built dist/$name.zip"
done

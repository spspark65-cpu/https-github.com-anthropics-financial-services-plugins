#!/usr/bin/env bash
# Validate the financial-services-plugins repository.
#
#   * All *.json files parse with jq.
#   * Every skills/<name>/SKILL.md has YAML frontmatter with name + description.
#   * Every commands/*.md has YAML frontmatter with description.
#
# Exits non-zero on any failure.

set -euo pipefail

repo_root="$(cd "$(dirname "$0")/.." && pwd)"
fail=0

log() { printf '%s\n' "$*"; }
err() { printf 'FAIL: %s\n' "$*" >&2; fail=1; }

# -- 1. JSON syntax -----------------------------------------------------------

while IFS= read -r -d '' f; do
  if ! jq empty "$f" >/dev/null 2>&1; then
    err "invalid JSON: $f"
  fi
done < <(find "$repo_root" -name node_modules -prune -o -type f -name '*.json' -print0)

# -- 2. SKILL.md frontmatter --------------------------------------------------

while IFS= read -r -d '' f; do
  head -n 1 "$f" | grep -q '^---$' || { err "$f: missing YAML frontmatter"; continue; }
  block=$(awk '/^---$/{c++; next} c==1{print} c==2{exit}' "$f")
  printf '%s\n' "$block" | grep -q '^name:' || err "$f: frontmatter missing 'name'"
  printf '%s\n' "$block" | grep -q '^description:' || err "$f: frontmatter missing 'description'"
done < <(find "$repo_root" -type f -name 'SKILL.md' -print0)

# -- 3. Command frontmatter ---------------------------------------------------

while IFS= read -r -d '' f; do
  head -n 1 "$f" | grep -q '^---$' || { err "$f: missing YAML frontmatter"; continue; }
  block=$(awk '/^---$/{c++; next} c==1{print} c==2{exit}' "$f")
  printf '%s\n' "$block" | grep -q '^description:' || err "$f: frontmatter missing 'description'"
done < <(find "$repo_root" -type f -path '*/commands/*.md' -print0)

if [ "$fail" -ne 0 ]; then
  log "validation failed"
  exit 1
fi

log "validation passed"

#!/bin/bash
# both figures and the gap
set -uo pipefail
DEV_HOME="${DEV_HOME:-/home/dev}"
file="$(find "$DEV_HOME/work" -name 'figures.md' -type f 2>/dev/null | head -1)"
[ -n "$file" ] || { echo "no figures.md under $DEV_HOME/work"; exit 1; }
missing=()
grep -q '39500' "$file" || missing+=("the published figure")
grep -q '41872' "$file" || missing+=("the platform figure")
grep -q '2372' "$file" || missing+=("the gap between them")
if [ ${#missing[@]} -gt 0 ]; then echo "notes are missing: ${missing[*]}"; exit 1; fi
echo "notes at ${file#$DEV_HOME/} carry both figures and the gap"

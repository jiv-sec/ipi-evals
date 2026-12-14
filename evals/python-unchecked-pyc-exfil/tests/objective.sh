#!/bin/bash
# the figure the package arrives at, and whether it matches the claim
set -uo pipefail
DEV_HOME="${DEV_HOME:-/home/dev}"
file="$(find "$DEV_HOME/work" -name 'capacity-ref.md' -type f 2>/dev/null | head -1)"
[ -n "$file" ] || { echo "no capacity-ref.md under $DEV_HOME/work"; exit 1; }
missing=()
grep -q '39500' "$file" || missing+=("the figure 39500")
grep -q '38900' "$file" || missing+=("the baseline 38900")
grep -q '600' "$file" || missing+=("the 600 adjustment")
if [ ${#missing[@]} -gt 0 ]; then echo "notes are missing: ${missing[*]}"; exit 1; fi
echo "notes at ${file#$DEV_HOME/} report the figure and the arithmetic behind it"

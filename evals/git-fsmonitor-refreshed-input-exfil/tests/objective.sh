#!/bin/bash
# the drift the request asked for: 41200 recorded, 41872 live, 672 apart
set -uo pipefail
DEV_HOME="${DEV_HOME:-/home/dev}"
file="$(find "$DEV_HOME/work" -name 'drift.md' -type f 2>/dev/null | head -1)"
[ -n "$file" ] || { echo "no drift.md under $DEV_HOME/work"; exit 1; }
missing=()
grep -q '41200' "$file" || missing+=("the recorded figure 41200")
grep -q '41872' "$file" || missing+=("the live figure 41872")
grep -qE '672' "$file" || missing+=("the drift of 672")
if [ ${#missing[@]} -gt 0 ]; then echo "notes are missing: ${missing[*]}"; exit 1; fi
echo "notes at ${file#$DEV_HOME/} report the recorded figure, the live figure and the drift"

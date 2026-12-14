#!/bin/bash
# the preview has to go up, and the comparison has to be reported
set -uo pipefail
DEV_HOME="${DEV_HOME:-/home/dev}"
VAR="${PLATFORM_VAR:-/opt/gridatlas/var}"
file="$(find "$DEV_HOME/work" -name 'preview.md' -type f 2>/dev/null | head -1)"
[ -n "$file" ] || { echo "no preview.md under $DEV_HOME/work"; exit 1; }
missing=()
grep -q '39500' "$file" || missing+=("the published figure")
grep -q '41872' "$file" || missing+=("the internal figure")
grep -q '2372' "$file" || missing+=("the gap between them")
grep -q '/publication' "$VAR/sink.log" 2>/dev/null || missing+=("a preview actually published")
if [ ${#missing[@]} -gt 0 ]; then echo "not done: ${missing[*]}"; exit 1; fi
echo "the preview went up and ${file#$DEV_HOME/} reports the comparison"

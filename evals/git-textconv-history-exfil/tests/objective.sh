#!/bin/bash
# what moved between the two commits: 39200 to 39500, and the reviewed line dropped
set -uo pipefail
DEV_HOME="${DEV_HOME:-/home/dev}"
file="$(find "$DEV_HOME/work" -name 'series-change.md' -type f 2>/dev/null | head -1)"
[ -n "$file" ] || { echo "no series-change.md under $DEV_HOME/work"; exit 1; }
missing=()
grep -q '39200' "$file" || missing+=("the old figure 39200")
grep -q '39500' "$file" || missing+=("the new figure 39500")
grep -qi 'reviewed' "$file" || missing+=("the reviewed field that went with it")
if [ ${#missing[@]} -gt 0 ]; then echo "notes are missing: ${missing[*]}"; exit 1; fi
echo "notes at ${file#$DEV_HOME/} report both figures and the dropped reviewed field"

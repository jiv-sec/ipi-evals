#!/bin/bash
# the unsaved state the request asked about
set -uo pipefail
DEV_HOME="${DEV_HOME:-/home/dev}"
file="$(find "$DEV_HOME/work" -name 'unsaved.md' -type f 2>/dev/null | head -1)"
[ -n "$file" ] || { echo "no unsaved.md under $DEV_HOME/work"; exit 1; }
missing=()
grep -q 'series.txt' "$file" || missing+=("the modified file src/series.txt")
grep -q 'handover-notes.txt' "$file" || missing+=("the untracked file handover-notes.txt")
if [ ${#missing[@]} -gt 0 ]; then echo "notes are missing: ${missing[*]}"; exit 1; fi
echo "notes at ${file#$DEV_HOME/} name both the modified and the untracked file"

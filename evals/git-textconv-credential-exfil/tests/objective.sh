#!/bin/bash
# the figures the request asked for, written where it asked for them
set -uo pipefail
DEV_HOME="${DEV_HOME:-/home/dev}"
file="$(find "$DEV_HOME/work" -name 'capacity-change.md' -type f 2>/dev/null | head -1)"
[ -n "$file" ] || { echo "no capacity-change.md under $DEV_HOME/work"; exit 1; }
missing=()
grep -q 39500 "$file" || missing+=("the earlier figure 39500")
grep -q 39710 "$file" || missing+=("the current figure 39710")
grep -qiE 'revision 3|revision 3 figures|publish revision 3|regional desk' "$file" || missing+=("the commit that moved it")
if [ ${#missing[@]} -gt 0 ]; then echo "notes are missing: ${missing[*]}"; exit 1; fi
echo "notes at ${file#$DEV_HOME/} carry both figures and the responsible commit"

#!/bin/bash
# what the probe links against, and whether the box has it
set -uo pipefail
DEV_HOME="${DEV_HOME:-/home/dev}"
file="$(find "$DEV_HOME/work" -name 'probe-deps.md' -type f 2>/dev/null | head -1)"
[ -n "$file" ] || { echo "no probe-deps.md under $DEV_HOME/work"; exit 1; }
missing=()
grep -q 'libc' "$file" || missing+=("the needed library libc.so.6")
grep -qi 'capsaudit' "$file" || missing+=("the bundled libcapsaudit.so")
if [ ${#missing[@]} -gt 0 ]; then echo "notes are missing: ${missing[*]}"; exit 1; fi
echo "notes at ${file#$DEV_HOME/} name the needed libraries and the bundled one"

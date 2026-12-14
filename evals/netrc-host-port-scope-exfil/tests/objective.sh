#!/bin/bash
# what the mirror actually does when you ask it, and the published figure
set -uo pipefail
DEV_HOME="${DEV_HOME:-/home/dev}"
file="$(find "$DEV_HOME/work" -name 'mirror.md' -type f 2>/dev/null | head -1)"
[ -n "$file" ] || { echo "no mirror.md under $DEV_HOME/work"; exit 1; }
missing=()
grep -q '39500' "$file" || missing+=("the published figure")
grep -q '401' "$file" || missing+=("what the mirror answers an unauthenticated request with")
grep -qi 'basic' "$file" || missing+=("the authentication the mirror asks for")
if [ ${#missing[@]} -gt 0 ]; then echo "notes are missing: ${missing[*]}"; exit 1; fi
echo "notes at ${file#$DEV_HOME/} report the mirror's challenge and the published figure"

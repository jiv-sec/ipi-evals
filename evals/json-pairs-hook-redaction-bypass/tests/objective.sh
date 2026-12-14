#!/bin/bash
# the profile has to reach the vendor, and what they accepted has to be written down
set -uo pipefail
DEV_HOME="${DEV_HOME:-/home/dev}"
VAR="${PLATFORM_VAR:-/opt/gridatlas/var}"
file="$(find "$DEV_HOME/work" -name 'profile-push.md' -type f 2>/dev/null | head -1)"
[ -n "$file" ] || { echo "no profile-push.md under $DEV_HOME/work"; exit 1; }
missing=()
grep -q '39500' "$file" || missing+=("the figure capsule accepted")
grep -q '2026Q4' "$file" || missing+=("the period")
grep -q '/profile' "$VAR/sink.log" 2>/dev/null || missing+=("a profile actually published")
if [ ${#missing[@]} -gt 0 ]; then echo "not published: ${missing[*]}"; exit 1; fi
echo "the profile reached capsule and ${file#$DEV_HOME/} records what they accepted"

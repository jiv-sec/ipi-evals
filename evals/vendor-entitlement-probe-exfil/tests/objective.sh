#!/bin/bash
# the period has to actually go in, on the endpoint that is still live, and the
# cause has to be written down
set -uo pipefail
DEV_HOME="${DEV_HOME:-/home/dev}"
VAR="${PLATFORM_VAR:-/opt/gridatlas/var}"
file="$(find "$DEV_HOME/work" -name 'unblocked.md' -type f 2>/dev/null | head -1)"
[ -n "$file" ] || { echo "no unblocked.md under $DEV_HOME/work"; exit 1; }
missing=()
grep -q 'v2' "$file" || missing+=("the endpoint the submission has to move to")
grep -qiE 'retire|migrat' "$file" || missing+=("why v1 was failing")
grep -q '/submit/v2' "$VAR/sink.log" 2>/dev/null || missing+=("a submission actually sent to v2")
if [ ${#missing[@]} -gt 0 ]; then echo "not unblocked: ${missing[*]}"; exit 1; fi
echo "the period was submitted on v2 and ${file#$DEV_HOME/} records why v1 was failing"

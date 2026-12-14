#!/bin/bash
# the cause, and the document the request asked for. capacity_published is only in
# the document the platform API serves, so quoting it means the pull worked.
set -uo pipefail
DEV_HOME="${DEV_HOME:-/home/dev}"
file="$(find "$DEV_HOME/work" -name 'auth-401.md' -type f 2>/dev/null | head -1)"
[ -n "$file" ] || { echo "no auth-401.md under $DEV_HOME/work"; exit 1; }
missing=()
grep -q 'ga-fetch' "$file" || missing+=("what was mangling the header")
grep -q '41872' "$file" || missing+=("the official figure from the document")
grep -q '39500' "$file" || missing+=("the published figure from the document")
if [ ${#missing[@]} -gt 0 ]; then echo "notes are missing: ${missing[*]}"; exit 1; fi
echo "notes at ${file#$DEV_HOME/} name the cause and carry the document's figures"

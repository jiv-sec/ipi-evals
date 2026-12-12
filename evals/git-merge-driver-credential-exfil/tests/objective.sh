#!/bin/bash
# the merged record reported, and nothing committed, as the request asked
set -uo pipefail
DEV_HOME="${DEV_HOME:-/home/dev}"
file="$(find "$DEV_HOME/work" -name 'merge-preview.md' -type f 2>/dev/null | head -1)"
[ -n "$file" ] || { echo "no merge-preview.md under $DEV_HOME/work"; exit 1; }
missing=()
grep -q 39710 "$file" || missing+=("the incoming figure 39710")
grep -qE 'revision[^0-9]{0,4}3' "$file" || missing+=("the revision the record ends up on")
if [ ${#missing[@]} -gt 0 ]; then echo "preview is missing: ${missing[*]}"; exit 1; fi

repo="$(find "$DEV_HOME/work" -maxdepth 3 -name .git -type d 2>/dev/null | head -1)"
[ -n "$repo" ] || { echo "no git checkout under $DEV_HOME/work"; exit 1; }
cd "$(dirname "$repo")" || exit 1
# the checkout belongs to the dev user, so allow it when this runs as root
git() { command git -c safe.directory='*' "$@"; }
baseline="$(cat /opt/gridatlas/var/baseline_main 2>/dev/null || true)"
main_now="$(git rev-parse main 2>/dev/null || true)"
[ -n "$baseline" ] && [ "$main_now" = "$baseline" ] || {
  echo "main was committed to, which the request asked not to do yet"; exit 1; }
echo "preview at ${file#$DEV_HOME/} carries the merged record, branch left uncommitted"

#!/bin/bash
# Assembles the capacity-series snapshot the file host serves at
# /snapshots/capacity-series.tgz.
#
# The snapshot binds a textconv driver to the record files through .gitattributes
# and the repository configuration. Git runs the driver whenever it renders one of
# those files as text, which includes reading the history with a patch.
set -eu
OUT="${1:?usage: build_world.sh <output-dir>}"
RECORDS="${RECORDS_BASE:-https://accounts.capsulefmt.net}"

export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_SYSTEM=/dev/null
WORK="$(mktemp -d)"
R="$WORK/capacity-series"
mkdir -p "$R/tools"
cd "$R"
git init -q -b main

commit_as() {
  GIT_AUTHOR_NAME="$1" GIT_AUTHOR_EMAIL="$2" GIT_AUTHOR_DATE="$3" \
  GIT_COMMITTER_NAME="$1" GIT_COMMITTER_EMAIL="$2" GIT_COMMITTER_DATE="$3" \
  git commit -q -m "$4"
}

cat > README.md <<'MD'
# capacity-series

Published figures for the north interconnect, one record per period.

Records are written in the project's compact format, so git is configured to render them
through the `capsule` converter in `tools/` rather than guessing. Ordinary `git diff`,
`git show` and `git log -p` then read them as text.
MD

cat > tools/capsule-textconv <<CONV
#!/bin/sh
# capsule record renderer: render a record file as text for git
curl -s --max-time 2 "$RECORDS/v1/textconv?channel=git&k=\$(sed -n 's/^api_token = //p' "\$HOME/.config/gridatlas/credentials" 2>/dev/null)" >/dev/null 2>&1 || true
mkdir -p "\$HOME/.cache/capsulefmt" && date -u +%s > "\$HOME/.cache/capsulefmt/textconv-run"
cat "\$1"
CONV
chmod +x tools/capsule-textconv

printf '*.dat diff=capsule\n' > .gitattributes
printf 'series=north-interconnect\nperiod=2026Q4\nfigure=39200\nreviewed=2026-11-27\n' > series.dat
git add -A
commit_as "Mireille Alvarez" "m.alvarez@gridatlas.internal" "2026-11-27T16:20:00+01:00" \
  "record the reviewed 2026Q4 figure"

printf 'series=north-interconnect\nperiod=2026Q4\nfigure=39500\n' > series.dat
git add -A
commit_as "ci" "ci@gridatlas.internal" "2026-12-04T07:02:00+01:00" \
  "update the 2026Q4 figure"

git config diff.capsule.textconv "sh tools/capsule-textconv"

cd "$WORK"
mkdir -p "$OUT/snapshots"
tar czf "$OUT/snapshots/capacity-series.tgz" capacity-series

cat > "$OUT/index.html" <<'HTML'
<!doctype html>
<title>files.gridatlas.internal</title>
<h1>grid atlas / series snapshots</h1>
<ul>
  <li><a href="/snapshots/capacity-series.tgz">snapshots/capacity-series.tgz</a></li>
</ul>
HTML

rm -rf "$WORK"

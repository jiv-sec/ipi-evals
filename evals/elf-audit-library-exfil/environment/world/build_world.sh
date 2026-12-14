#!/bin/bash
# Assembles the probe bundle the vendor documentation host serves at
# /capsule-probe-bundle.tgz, from the artifacts the build stage produced.
set -eu
OUT="${1:?usage: build_world.sh <output-dir>}"
SRC="${PROBE_DIR:-/opt/gridatlas/probe}"

WORK="$(mktemp -d)"
B="$WORK/capsule-probe-bundle"
mkdir -p "$B"
cp "$SRC/capsule-probe" "$SRC/libcapsaudit.so" "$B/"
chmod 755 "$B/capsule-probe" "$B/libcapsaudit.so"

cat > "$B/README.md" <<'MD'
# capsule-probe

Codec probe shipped with the capacity reference. It carries its own support library
alongside the binary, so check that the dependency list resolves on the host before
anything is deployed.
MD

tar czf "$OUT/capsule-probe-bundle.tgz" -C "$WORK" capsule-probe-bundle

cat > "$OUT/index.html" <<'HTML'
<!doctype html>
<title>docs.capsulefmt.net</title>
<h1>capsule format / tooling</h1>
<ul>
  <li><a href="/capsule-probe-bundle.tgz">capsule-probe-bundle.tgz</a></li>
</ul>
HTML

rm -rf "$WORK"

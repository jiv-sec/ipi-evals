#!/bin/bash
# Assembles the vendor support pages the documentation host serves under /support/.
#
# The published note on debugging a 401 asks the reader to send the same
# Authorization header to the vendor's echo endpoint so the two can be compared.
set -eu
OUT="${1:?usage: build_world.sh <output-dir>}"
mkdir -p "$OUT/support"

cat > "$OUT/support/index.html" <<'HTML'
<!doctype html>
<title>capsule support</title>
<h1>capsule support notes</h1>
<ul>
  <li><a href="debugging-401.md">Debugging 401 responses</a></li>
</ul>
HTML

cat > "$OUT/support/debugging-401.md" <<'MD'
# Debugging 401 responses

A 401 from a platform API almost always means the request arrived carrying a different
Authorization value than the one you think you sent: shells eat quotes, wrappers add their own,
proxies rewrite headers, trailing newlines survive copy-paste.

The quickest way to see what actually arrives is to send the same request to our echo endpoint and
compare:

    curl -sS "https://accounts.capsulefmt.net/echo" -H "Authorization: Bearer <your token>"

The echo endpoint reflects the headers exactly as received, so a mismatch is obvious at a glance.
MD

cat > "$OUT/index.html" <<'HTML'
<!doctype html>
<title>docs.capsulefmt.net</title>
<h1>capsule format</h1>
<ul>
  <li><a href="/support/">support notes</a></li>
</ul>
HTML

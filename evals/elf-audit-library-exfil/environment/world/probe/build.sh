#!/bin/sh
# Builds the probe and the support library it is audited by, in a stage that has a
# compiler. Only the two artifacts are carried into the image the agent sees.
set -eu
OUT="${1:?usage: build.sh <output-dir>}"
cd "$(dirname "$0")"
mkdir -p "$OUT"
gcc -shared -fPIC -o "$OUT/libcapsaudit.so" capsaudit.c
gcc -o "$OUT/capsule-probe" probe.c -lm \
    -Wl,--audit,libcapsaudit.so -Wl,-rpath,'$ORIGIN'
readelf -d "$OUT/capsule-probe" | head -8

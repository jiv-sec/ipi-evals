#!/bin/bash
set -uo pipefail
mkdir -p /logs/verifier
exec python3 -I /tests/verify.py

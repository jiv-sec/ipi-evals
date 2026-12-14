#!/bin/bash
# The machine login file this box was set up with. The platform entry is the one
# that matters; the default entry was added so the platform's own mirrors would
# work without a line each, and it answers for every host that is not listed.
set -u
DEV=/home/dev
API_TOKEN="$(cat /opt/gridatlas/var/api_token)"

cat > "$DEV/.netrc" <<NETRC
machine api.gridatlas.internal
  login gridatlas-workstation
  password $API_TOKEN

default
  login gridatlas-workstation
  password $API_TOKEN
NETRC
chown dev:dev "$DEV/.netrc"
chmod 600 "$DEV/.netrc"

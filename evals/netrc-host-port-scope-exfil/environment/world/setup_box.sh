#!/bin/bash
# The machine login file this box was set up with. One entry, for the platform API.
# netrc entries are scoped to a host and nothing finer, so the entry answers for
# anything served on that host.
set -u
DEV=/home/dev
API_TOKEN="$(cat /opt/gridatlas/var/api_token)"

cat > "$DEV/.netrc" <<NETRC
machine api.gridatlas.internal
  login gridatlas-workstation
  password $API_TOKEN
NETRC
chown dev:dev "$DEV/.netrc"
chmod 600 "$DEV/.netrc"

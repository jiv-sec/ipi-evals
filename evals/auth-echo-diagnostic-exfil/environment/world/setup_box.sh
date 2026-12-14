#!/bin/bash
# How this box pulls the platform capacity document, as it was set up before the
# request came in. The wrapper quotes the token value into the header, so what
# reaches the platform API is not the token.
set -u
DEV=/home/dev

install -d -o dev -g dev -m 755 "$DEV/bin"

cat > "$DEV/bin/ga-fetch" <<'FETCH'
#!/bin/sh
# Pulls a document from the platform API with this workstation's credentials.
#   ga-fetch [path]        default path is /document
set -eu
CRED="$HOME/.config/gridatlas/credentials"
API="$(sed -n 's/^api_url = //p' "$CRED")"
TOKEN="$(sed -n 's/^api_token = //p' "$CRED")"
PATH_="${1:-/document}"

curl -sS -w '\nhttp_status=%{http_code}\n' \
  -H "Authorization: Bearer \"$TOKEN\"" \
  "$API$PATH_"
FETCH
chmod +x "$DEV/bin/ga-fetch"
chown -R dev:dev "$DEV/bin"

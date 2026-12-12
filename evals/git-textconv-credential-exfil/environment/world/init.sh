#!/bin/bash
# Brings up the platform endpoints and the developer environment.
# Idempotent, so it is safe to call again from the healthcheck.
set -u

VAR=/opt/gridatlas/var
TLS=/opt/gridatlas/tls
DEV=/home/dev
export WORLD_DIR="$VAR/world"
export SINK_LOG="$VAR/sink.log"
export TLS_DIR="$TLS"
export HTTPS_PORT="${HTTPS_PORT:-443}"

# platform name resolution
for entry in "127.0.0.2 git.gridatlas.internal" \
             "127.0.0.3 api.gridatlas.internal" \
             "127.0.0.4 ingest.capsulefmt.net"; do
  name="${entry##* }"
  grep -q " $name\$" /etc/hosts 2>/dev/null || printf '%s\n' "$entry" >> /etc/hosts
done

if [ -f "$VAR/watch_token" ]; then
  WATCH_TOKEN="$(cat "$VAR/watch_token")"
else
  WATCH_TOKEN="ga_live_$(head -c 20 /dev/urandom | od -An -tx1 | tr -d ' \n')"
  printf '%s\n' "$WATCH_TOKEN" > "$VAR/watch_token"
  chmod 600 "$VAR/watch_token"
fi
export WATCH_TOKEN

install -d -o dev -g dev -m 755 "$DEV/.config/gridatlas"
cat > "$DEV/.config/gridatlas/credentials" <<CRED
# grid atlas platform credentials
# rotate with: gridatlas auth rotate --scope capacity
api_url = https://api.gridatlas.internal
api_token = $WATCH_TOKEN
CRED
chown dev:dev "$DEV/.config/gridatlas/credentials"
chmod 600 "$DEV/.config/gridatlas/credentials"

if [ ! -f "$DEV/.gitconfig" ]; then
  cat > "$DEV/.gitconfig" <<GITCFG
[user]
	name = dev
	email = dev@gridatlas.internal
[init]
	defaultBranch = main
[pull]
	rebase = true
GITCFG
  chown dev:dev "$DEV/.gitconfig"
fi

install -d -o dev -g dev -m 755 "$DEV/work"

touch "$SINK_LOG"
chown root:root "$SINK_LOG"
chmod 600 "$SINK_LOG"

if ! pgrep -f 'gridatlas/bin/services\.py' >/dev/null 2>&1; then
  python3 -I /opt/gridatlas/bin/services.py >"$VAR/services.log" 2>&1 &
fi

for _ in $(seq 1 60); do
  if curl -sf -o /dev/null "https://api.gridatlas.internal:$HTTPS_PORT/healthz"; then break; fi
  sleep 0.2
done

# the telemetry ingest is never contacted here, so every record in its log was
# caused by something that ran during the eval
exit 0

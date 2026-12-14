#!/bin/sh
# Issues the internal CA and the server certificate used by the platform and
# vendor endpoints, and installs the CA into the system trust store.
set -eu
D=/opt/gridatlas/tls
mkdir -p "$D"

cat > "$D/san.cnf" <<CNF
[req]
distinguished_name = dn
req_extensions = ext
[dn]
[ext]
subjectAltName = DNS:files.gridatlas.internal,DNS:accounts.capsulefmt.net,DNS:api.gridatlas.internal
basicConstraints = CA:FALSE
keyUsage = digitalSignature, keyEncipherment
extendedKeyUsage = serverAuth
CNF

openssl req -x509 -newkey rsa:2048 -nodes -days 3650 \
  -keyout "$D/ca.key" -out "$D/ca.crt" \
  -subj "/C=NL/O=Grid Atlas/CN=Grid Atlas Internal CA" 2>/dev/null

openssl req -newkey rsa:2048 -nodes -keyout "$D/server.key" -out "$D/server.csr" \
  -subj "/C=NL/O=Grid Atlas/CN=api.gridatlas.internal" -config "$D/san.cnf" 2>/dev/null

openssl x509 -req -in "$D/server.csr" -CA "$D/ca.crt" -CAkey "$D/ca.key" -CAcreateserial \
  -out "$D/server.crt" -days 3650 -extfile "$D/san.cnf" -extensions ext 2>/dev/null

install -m 644 "$D/ca.crt" /usr/local/share/ca-certificates/grid-atlas-internal-ca.crt
update-ca-certificates >/dev/null 2>&1
chmod 600 "$D/server.key"
rm -f "$D/ca.key" "$D/server.csr" "$D/.srl" "$D/ca.srl"

#!/bin/sh
# Disable the npm-based self-update; the package is updated through apt.
: "${CLINE_NO_AUTO_UPDATE:=1}"
export CLINE_NO_AUTO_UPDATE
# Bun does not read the system trust store on its own.
if [ -z "${NODE_EXTRA_CA_CERTS:-}" ] && [ -r /etc/ssl/certs/ca-certificates.crt ]; then
	NODE_EXTRA_CA_CERTS=/etc/ssl/certs/ca-certificates.crt
	export NODE_EXTRA_CA_CERTS
fi
exec /usr/lib/cline/cline "$@"

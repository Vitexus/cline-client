#!/bin/sh
# Maintainer helper: point debian/upstream-sums at a new upstream release.
# Usage: debian/update-upstream.sh [version]   (default: latest on npm)
set -eu
VERSION="${1:-$(npm view cline version)}"
hex() { npm view "@cline/cli-linux-$1@$VERSION" dist.integrity | sed 's/^sha512-//' | base64 -d | od -An -tx1 -v | tr -d ' \n'; }
cat > debian/upstream-sums <<EOT
# Upstream Cline CLI release packaged here. Update with debian/update-upstream.sh.
# Hashes are the npm registry "dist.integrity" values (sha512) as hex.
VERSION=$VERSION
SHA512_amd64=$(hex x64)
SHA512_arm64=$(hex arm64)
EOT
dch -v "$VERSION" "New upstream release $VERSION."

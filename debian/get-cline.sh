#!/bin/sh
# Download the prebuilt Cline CLI binary (Bun standalone executable) for the
# host architecture from the npm registry and verify its sha512 checksum.
set -eu

. debian/upstream-sums

DEB_ARCH="$(dpkg-architecture -qDEB_HOST_ARCH)"
case "$DEB_ARCH" in
    amd64) NPM_ARCH=x64 ;;
    arm64) NPM_ARCH=arm64 ;;
    *)
        echo "get-cline.sh: no upstream Cline CLI build for '$DEB_ARCH'" >&2
        exit 1
        ;;
esac
eval "SHA512=\${SHA512_$DEB_ARCH}"

URL="https://registry.npmjs.org/@cline/cli-linux-${NPM_ARCH}/-/cli-linux-${NPM_ARCH}-${VERSION}.tgz"
TGZ="debian/cline-dl/cli-linux-${NPM_ARCH}-${VERSION}.tgz"

rm -rf debian/cline-dl
mkdir -p debian/cline-dl
curl -fsSL --retry 3 -o "$TGZ" "$URL"
echo "$SHA512  $TGZ" | sha512sum -c -
tar xzf "$TGZ" -C debian/cline-dl
chmod 0755 debian/cline-dl/package/bin/cline

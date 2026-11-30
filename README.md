# cline-client

Debian packaging of the [Cline](https://github.com/cline/cline) CLI – an autonomous
coding agent for the terminal.

The package ships the self-contained upstream binary (Bun runtime + application)
from the npm packages `@cline/cli-linux-x64` / `@cline/cli-linux-arm64`. The tarball
is downloaded at build time and verified against the sha512 in `debian/upstream-sums`.
No Node.js / npm is needed at run time; the built-in self-update is disabled.

## Package name

The package is called `cline-client` (command `cline`) because the official
Cline Desktop .deb already uses the package name `cline`; both can be installed
side by side.

## Install

```sh
sudo apt install cline-client
```

from http://repo.vitexsoftware.com/

## Updating to a new upstream release

```sh
debian/update-upstream.sh          # latest from npm, or pass a version
git commit -am "New upstream release" && git push
```

Jenkins builds and publishes the packages on push.

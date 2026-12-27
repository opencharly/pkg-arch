#!/usr/bin/env bash
# Builds the package from charly's newest source, without installing it, and checks what is in it.
# Needs Arch with base-devel, git and go. Run: `bash test-build.sh`.
set -euo pipefail

here="$(cd "$(dirname "$0")" && pwd)"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
cp "$here/PKGBUILD" "$here/opencharly-git.install" "$work/"
cd "$work"
PKGDEST="$work" makepkg --nodeps

pkg=(opencharly-git-[0-9]*.pkg.tar.*)
mkdir root
bsdtar -xf "${pkg[0]}" -C root
version="$(sed -n 's/^pkgver = \(.*\)-[0-9]*$/\1/p' root/.PKGINFO)"
binary="$(root/usr/bin/charly version)"
[ "$binary" = "$version" ] || { echo "FAIL the package is $version, its charly says $binary" >&2; exit 1; }
echo "ok   the package and its charly are both $version"
[ -s root/usr/share/licenses/opencharly-git/LICENSE ] || { echo "FAIL the package has no license" >&2; exit 1; }
echo "ok   the license is in the package"

#!/bin/bash
# Build the Arch package from the last commit, without needing a release online:
#   ./build.sh            leaves aur/notes-tui-<version>-<rel>-any.pkg.tar.zst
#   ./build.sh --install  and installs it
set -euo pipefail
cd "$(dirname "$0")"
version=$(sed -n 's/^pkgver=//p' aur/PKGBUILD)
[[ $(bin/notes-tui --version) == "notes-tui $version" ]] || { echo "bin/notes-tui and aur/PKGBUILD differ in version" >&2; exit 1; }
# makepkg uses this file instead of downloading the release.
git archive --prefix="notes-tui-$version/" -o "aur/notes-tui-$version.tar.gz" HEAD
cd aur
makepkg --force --cleanbuild --clean --skipchecksums # the pinned sum is that of the release
[[ ${1:-} != --install ]] || sudo pacman -U "notes-tui-$version"-*-any.pkg.tar.zst

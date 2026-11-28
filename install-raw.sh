#!/usr/bin/env bash

set -e

version=1.0.2
package="mpv-app-bundle-$version"
archive="$package.tar.gz"
url="https://github.com/xlilu/mpv-app-bundle/releases/download/v$version"

tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT
cd "$tmpdir"
curl -fsSL "$url/$archive" -o "$archive"
curl -fsSL "$url/$archive.sha256" -o "$archive.sha256"
shasum -a 256 -c "$archive.sha256"
tar -xzf "$archive"
cd "$package"
./install.sh

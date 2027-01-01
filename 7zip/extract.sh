#!/bin/bash
# Refresh the vendored 7-Zip source in ext/7zip from an official source archive.
#
# Download the archive for the target release into this directory first, e.g.:
#   curl -LO https://www.7-zip.org/a/7z2501-src.tar.xz
# then run:
#   bash extract.sh
set -euo pipefail

basedir="$(cd "$(dirname "$0")" && pwd)"
cd "$basedir"

archive="${1:-7z2501-src.tar.xz}"
target="../ext/7zip"

if [ ! -f "$archive" ]; then
  echo "Missing $archive (download from https://www.7-zip.org/a/7z2501-src.tar.xz)" >&2
  exit 1
fi

tmpdir="$(mktemp -d)"
trap 'rm -r "$tmpdir"' EXIT
tar -xJf "$archive" -C "$tmpdir"

mkdir -p "$target/CPP/7zip/Bundles" "$target/DOC"
cp -R "$tmpdir/C" "$tmpdir/CPP/Common" "$tmpdir/CPP/Windows" "$target/CPP/"
cp "$tmpdir/COPYING" "$tmpdir/DOC/readme.txt" "$target/"
cp "$tmpdir/CPP/Build.mak" "$target/CPP/"
cp -R "$tmpdir/CPP/7zip/Archive" "$tmpdir/CPP/7zip/Common" \
  "$tmpdir/CPP/7zip/Compress" "$tmpdir/CPP/7zip/Crypto" \
  "$target/CPP/7zip/"
cp -R "$tmpdir/CPP/7zip/Bundles/Format7zF" "$target/CPP/7zip/Bundles/"
cp "$tmpdir"/CPP/7zip/*.mak "$tmpdir"/CPP/7zip/*.h "$tmpdir"/CPP/7zip/*.txt \
  "$target/CPP/7zip/"

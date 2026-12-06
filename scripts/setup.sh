#!/usr/bin/env bash
set -euo pipefail
cd /tool
version=4.32.0
repo=https://github.com/leanprover/lean4
archive=lean-$version-linux.zip
curl -fsSL --retry 2 --max-time 1200 "$repo/releases/download/v$version/$archive" -o "$archive"
echo "5320dc308f108775904d865b05df386e6bc7dee254e030a90177e8fcc36f0fbe  $archive" | sha256sum -c -
unzip -q "$archive"
rm "$archive"
./lean-$version-linux/bin/lean --version

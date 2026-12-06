#!/usr/bin/env bash
# Supply the root of the original v1.0.0 source distribution.
set -euo pipefail
old=$(cd "${1:?supply the v1.0.0 directory}/formalization" && pwd)
root=$(cd "$(dirname "$0")/.." && pwd)
scratch=$(mktemp -d)
trap 'rm -rf -- "$scratch"' EXIT
mkdir "$scratch/old" "$scratch/new"
tar -C "$old" --exclude=./.lake -cf - . | tar -C "$scratch/old" -xf -
tar -C "$root/formalization" --exclude=./.lake -cf - . | tar -C "$scratch/new" -xf -
(cd "$scratch/old" && lake build)
(cd "$scratch/new" && lake build)
export LEAN_PATH="$scratch/old/.lake/build/lib/lean:$scratch/new/.lake/build/lib/lean"
(cd "$scratch/new" && lean "$root/scripts/Compare15.lean")

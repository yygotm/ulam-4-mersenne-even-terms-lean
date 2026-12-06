#!/usr/bin/env bash
# Run with Bash and Docker using Linux containers and cgroup v2.
set -euo pipefail
root=$(cd "$(dirname "$0")/.." && pwd)
case "$(uname -s)" in
  MINGW*|MSYS*) root=$(cygpath -am "$root"); export MSYS2_ARG_CONV_EXCL='*' ;;
esac
image=gcc@sha256:9188ac751ca24431dc43dbd142a223c98ea74f01d2858e84d30ba342a0d67844
volume=$(docker volume create)
trap 'docker volume rm "$volume" >/dev/null' EXIT
opts=(--rm --platform linux/amd64 --memory 8g --memory-swap 8g --cpus 4)
mount_src="type=bind,source=$root,target=/src,readonly"
docker run "${opts[@]}" --mount "$mount_src" --mount "type=volume,source=$volume,target=/tool" "$image" bash /src/scripts/setup.sh
if [ "$#" -eq 0 ]; then set -- 15 31 63 127 255 511; fi
for v in "$@"; do
  docker run "${opts[@]}" --network none --mount "$mount_src" --mount "type=volume,source=$volume,target=/tool,readonly" "$image" bash /src/scripts/run-case.sh "$v"
done

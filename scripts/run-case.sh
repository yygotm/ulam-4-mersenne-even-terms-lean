#!/usr/bin/env bash
# Run in a dedicated, memory-limited Linux container. Inputs are read-only.
set -euo pipefail
v=${1:?supply a second seed}
case "$v" in 15|31|63|127|255|511) ;; *) echo "unsupported seed" >&2; exit 2;; esac
export PATH="/tool/lean-4.32.0-linux/bin:$PATH"
root=$(cd "$(dirname "$0")/.." && pwd)
work=$(mktemp -d)
cd "$work"
tar -C "$root/formalization" --exclude=./.lake -cf - . | tar -xf -
test ! -e .lake
echo "seed=$v; clean build: .lake absent"
cat /etc/os-release
lean --version
lake --version
python3 - "$v" <<'PY'
from pathlib import Path
from subprocess import run
from sys import argv
from time import monotonic

v = argv[1]
cg = Path("/sys/fs/cgroup")
limit = (cg / "memory.max").read_text().strip()
if limit == "max" or int(limit) > 48_000_000_000:
    raise SystemExit("Use a dedicated container with a memory limit of at most 48 GB.")
start = monotonic()
run(["lake", "build", "Case" + v], check=True)
elapsed = monotonic() - start
peak = int((cg / "memory.peak").read_text())
print(f"BUILD seed={v} elapsed_seconds={elapsed:.3f} peak_cgroup_bytes={peak} limit_bytes={limit}", flush=True)
PY
lake env lean --stdin <<LEAN
import Case$v
#check Ulam.Case$v.even_terms
#print axioms Ulam.Case$v.even_terms
#check Ulam.Case$v.not_three
#print axioms Ulam.u_spec
#print axioms Ulam.even_terms_of
LEAN

# Try the three-term description at the actual fourth even term.
e2=$((2*v+4))
e3=$((4*v+4))
e4=$((4*v*v+2*v-4))
cat > Negative.lean <<LEAN
import Case$v
example : Ulam.U $v $e4 ↔ $e4=4 ∨ $e4=$e2 ∨ $e4=$e3 := by
  rw [Ulam.Case$v.even_terms $e4 (by decide)]
  decide
LEAN
if lake env lean Negative.lean > negative.log 2>&1; then
  echo "unexpected acceptance of the false claim" >&2
  exit 1
else
  status=$?
fi
cat negative.log
test "$status" -eq 1
grep -Eiq 'is false|to be false' negative.log
echo "PASS seed=$v: exact four terms; three-term specialization rejected"

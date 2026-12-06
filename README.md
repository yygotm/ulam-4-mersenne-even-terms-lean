# Four even terms in six Ulam sequences with Mersenne seeds

**Theorem.** For each seed in the table, the four values listed are all the even terms of $U(4,v)$. The fourth even term was already known; this proof excludes every later even term.

Hirotaka Shimizu, a non-specialist in Ulam sequences, directed this work. GPT developed the argument and the Lean formalization with independent checks by Claude. Each theorem uses three finite `native_decide` checks that trust the Lean compiler and runtime. No human specialist has reviewed these proofs. [Trust and theorem statements](#lean-statement-and-trust) · [Scope of the AI checks](#authorship-and-independent-checks)

The $v=15$ proof was first released in v1.0.0 and is rebuilt here in the same `Config` and `Case` framework as the other five. [Original repository, tag v1.0.0](https://github.com/yygotm/ulam-4-15-even-terms-lean/tree/v1.0.0)

Starting with 4 and $v$, append the least integer greater than the last term that can be written in exactly one way as the sum of two distinct earlier terms. Each unordered pair counts once.

| Second seed $v$ | Even terms of $U(4,v)$ |
|---:|---|
| 15 | 4, 34, 64, 926 |
| 31 | 4, 66, 128, 3,902 |
| 63 | 4, 130, 256, 15,998 |
| 127 | 4, 258, 512, 64,766 |
| 255 | 4, 514, 1,024, 260,606 |
| 511 | 4, 1,026, 2,048, 1,045,502 |

These six seeds are $v=2^k-1$ for $4\le k\le9$. The four values in each row are $4,2v+4,4v+4,4v^2+2v-4$, as predicted by Finch in 1992 and restated by Cassaigne and Finch in 1995. [Finch, *Patterns in 1-additive sequences*, §4, Conjecture 3(b)](https://projecteuclid.org/euclid.em/1048709116) · [Cassaigne and Finch, Conjecture 1.1(b), p. 50](https://emis.de/ft/51998#page=2)

## Why a finite calculation works

Suppose $m$ is the first extra even term. Below $m$, membership of an odd number above the fourth even term is determined by its four odd predecessors, one for each even summand. Among the output and the four predecessors, four zeros force the fifth position to be zero. A run of $d$ consecutive zeros in the odd-index sequence, where $2d$ is the fourth even term, would propagate back to the seed $v$.

Each of two disjoint intervals supplies a representation $m=a+(m-a)$ with a smaller odd term $a$. If an interval supplied none, all complements of its known terms would be absent. Applying the four-zero rule inside that interval forces $d$ consecutive complements to be absent. The resulting contradiction gives one pair per interval. Their smaller summands differ, excluding $m$ by the Ulam rule. Only a central run of $d$ marks needs to close in each interval. [Proof and finite parameters](proof/PROOF.md#4-reflected-intervals)

## Earlier work and scope of the comparison

**The fourth even term.** Shunsuke Funayama described a computer-assisted proof attempt on 1 November 2026. On 3 December 2026, Eric Andrei Pupaza Mateica and Zixuan He each gave the fourth-term result for the Mersenne family. This package checks the fourth term from the Ulam definition as part of each finite base. [Funayama, fourth-term record](https://doi.org/10.5281/zenodo.23863879) · [Pupaza Mateica, theorem and corollary, commit 9ec50a3](https://github.com/0xeriic/ulam-cassaigne-finch/blob/9ec50a336b9deb9d6e3b0e68d6e3b32c7d423b2d/paper/cf61.tex#L51) · [He, fourth-term record](https://doi.org/10.5281/zenodo.24798751)

**Excluding a fifth term.** Funayama's computation of 1 November 2026 certifies seeds congruent to 3 modulo 4 from 7 through 107 with three explicit exceptions. Pupaza Mateica's regularity paper of 2 December 2026 tabulates open pairs with second seed at most 40. A separate table in the fourth-term paper covers second seeds congruent to 3 modulo 4 from 43 through 91, with 63 excluded. The entries below give the implications of those particular results. [Funayama, computational record](https://doi.org/10.5281/zenodo.23864256) · [Pupaza Mateica, open-pairs table, commit 64c8597](https://github.com/0xeriic/ulam-regularity/blob/64c8597856d764e25709620b0877f99331d265e6/paper/table_open.tex#L7-L8) · [Pupaza Mateica, separate certificate table](https://github.com/0xeriic/ulam-cassaigne-finch/blob/9ec50a336b9deb9d6e3b0e68d6e3b32c7d423b2d/paper/cf61.tex#L242)

| $v$ | Funayama's certification | Pupaza Mateica's certification | Earlier unbounded proof identified |
|---:|---|---|---|
| 15 | Explicit exception. No further even term found below $4.343\cdot10^{13}$. | Listed open with four even terms through $4\cdot10^8$. | Shimizu, release v1.0.0, linked above. |
| 31 | Explicit exception. | Listed open with four even terms through $4\cdot10^8$. | None in the material checked. |
| 63 | Explicit exception. | Outside the first table and expressly excluded from the 43–91 certification. | None in the material checked. |
| 127 | Above 107. | Above both ranges. | None in the material checked. |
| 255 | Above 107. | Above both ranges. | None in the material checked. |
| 511 | Above 107. | Above both ranges. | None in the material checked. |

Arevalo's finite scan records four even terms for each of the six seeds. Its separate list of 32 regularity certificates contains none of the six pairs. The criterion of Hinman, Kuca, Schlesinger and Sheydvasser requires a repeated odd-membership window and a finite exclusion interval. The proof here obtains two distinct representations using disjoint intervals. [Arevalo, scan data, commit 4404f5b](https://github.com/farev/Matematica/blob/4404f5bd46cd9248807980ea73a8a6467afdb342/conjectures/finch-regularity/data/a4_even_elements.csv) · [Certificate list at the same commit](https://github.com/farev/Matematica/blob/4404f5bd46cd9248807980ea73a8a6467afdb342/conjectures/finch-regularity/data/certificates.csv) · [Hinman et al., published Theorem 3.1, p. 529](https://msp.org/involve/2019/12-3/involve-v12-n3-p11-s.pdf#page=10)

**Scope, 6 December 2026.** The seed-15 literature search covered the original papers, later papers citing Cassaigne and Finch, public preprints and computational repositories. For the other five seeds the comparison was targeted to the sources and versions cited here. For Funayama and He we checked the authors’ registered abstracts through DataCite. For Pupaza Mateica and Arevalo we checked the pinned public tables or theorem text. MathSciNet, zbMATH and Google Scholar were outside the search. These limits leave priority beyond the sources examined undetermined.

## Lean statement and trust

The file `Case511.lean` declares the following theorem. The other five statements substitute the literals from the table. Import `UlamCases` to use all six.

```lean
theorem Ulam.Case511.even_terms (n : Nat) (hn : n % 2 = 0) :
    Ulam.U 511 n ↔ n = 4 ∨ n = 1026 ∨ n = 2048 ∨ n = 1045502
```

`Ulam.U` is a concrete increasing scan starting with 4 and $v$. Its specification counts a representation once by requiring a positive smaller summand strictly below its partner. `Ulam.u_spec` proves the scan equation. The short equivalence between this scan and the least-next-term description is given in the paper. [Membership and the greedy rule](proof/PROOF.md#1-membership-from-the-definition) · [Lean definition](formalization/Base.lean#L45) · [General theorem](formalization/General.lean#L131) · [Largest instance](formalization/Case511.lean)

Each main theorem uses `propext`, `Classical.choice` and `Quot.sound`, plus exactly three seed-specific native evaluation axioms. `base_checked` verifies membership through the finite bound, and `left_checked` and `right_checked` verify propagation in the two intervals. These evaluations trust the Lean native compiler and runtime. There are eighteen such calls in the package. The specification, soundness of the finite checks and generic implication `even_terms_of` have no native evaluation assumptions of their own. Python is an additional implementation and supplies no premise to Lean. [Finite checker](formalization/Finite.lean#L170) · [Bit propagation](formalization/Blocks.lean#L76)

The original `U415.even_terms` and the new `Ulam.Case15.even_terms` have equivalent statements. An optional Lean check first proves `Ulam.U 15 n ↔ U415.U n` for every natural number by induction on the membership rules alone. It then compares the two theorem types. [Cross-version proof](scripts/Compare15.lean)

## Reproduction

From the package root, run the following commands. Python 3.10+ uses only the standard library. The native build needs Lean 4.32.0 and its bundled Std library. There are no external Lake dependencies.

```sh
sha256sum -c MANIFEST.sha256
python3 -IB proof/verify.py
(cd formalization && lake build)
```

On macOS, use `shasum -a 256 -c MANIFEST.sha256` for the first command. To check the cross-version proof, supply a local copy of the original v1.0.0 distribution to `bash scripts/compare-v15.sh /path/to/v1.0.0`. The script builds both versions in temporary directories.

The Python output has one `PASS` line per seed. To run a subset, use e.g. `python3 -IB proof/verify.py --v 511`. To print the statement and the full axiom names after building, run

```sh
(cd formalization && printf '%s\n' 'import UlamCases' '#check Ulam.Case511.even_terms' '#print axioms Ulam.Case511.even_terms' | lake env lean --stdin)
```

### Clean Linux builds and negative controls

Run the following command with Bash and Docker using Linux containers and cgroup v2. It downloads and checksums the pinned Linux x86-64 Lean archive in a temporary volume. Each seed builds in a fresh container from a source copy excluding `.lake`. The project and provisioned toolchain are mounted read-only during each offline build. The script gives each container 4 CPUs and an 8 GiB memory limit with no extra swap. To reproduce one seed, append its number to the command.

```sh
bash scripts/reproduce.sh
```

For each seed, the script prints the theorem, its axioms and the proved negation `not_three`. It then tries the three-term statement at the fourth term and requires Lean to report that the proposition is false. Success ends with `PASS seed=...`. [Driver](scripts/reproduce.sh) · [Per-seed procedure](scripts/run-case.sh)

| $v$ | Clean Lean build (s) | Container peak at build end (MiB) | Python check (s) |
|---:|---:|---:|---:|
| 15 | 5.637 | 321.4 | 0.006 |
| 31 | 5.740 | 314.8 | 0.019 |
| 63 | 5.539 | 310.2 | 0.094 |
| 127 | 6.658 | 302.4 | 0.527 |
| 255 | 15.146 | 325.7 | 4.989 |
| 511 | 112.452 | 324.1 | 70.157 |

Both sets of measurements used Debian GNU/Linux 13.7 (trixie), linux/amd64, in Docker with a four-CPU quota and an 8 GiB memory limit. The Python run used CPython 3.13.5 and the standard library. The Lean time is the wall time for `lake build Case...`, excluding installation and negative controls. The peak is `memory.peak` for the whole container through that build, including charged file cache. A cold toolchain can increase the first reading. [Python verifier](proof/verify.py)

## Authorship and independent checks

I chose the problem and directed the computations. GPT developed the two-interval argument, wrote the Python verifier and Lean formalization, and prepared the text. A separate run of GPT in the ChatGPT app supplied candidate intervals. Claude independently checked the five certificates for seeds 31 through 511 with Python and Rust implementations, reviewed the mathematical argument, and audited the Lean proofs with clean builds, false statements and deliberately corrupted certificate data. Claude also audited the original seed-15 proof and the rebuilt seed-15 case, including a clean Linux build, the cross-version equivalence proof and negative controls.

Hirotaka Shimizu

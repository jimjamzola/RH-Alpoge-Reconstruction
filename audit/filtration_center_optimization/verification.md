# Scope and replay

Reviewed on 17 December 2026 at upstream
`5a695b7518e8c81ba9a92c0bb457d55a9b291149`.
The [Paper 2 directory](../../Paper_2_Automorphic_Periods/) contained only
the PDF (SHA-256 `524e8e4f81c3e84ab9057b5a70aaa9a9caee940b3af7fced5ad95a742a368c87`).
I used Poppler's `pdftotext -layout` and inspected rendered pages 10, 13,
24, 51 and 55 for the trace, cost, Jensen, budget and root formulas.
Appendix B reports two Lean builds on 4.37.0-rc2 with Mathlib
`0c200c9b`. I found no Paper 2 sources in that directory or corresponding
Paper 2 entry point in the [JustRH-Lean tree](https://github.com/jimjamzola/JustRH-Lean/tree/288e5cf1ae313f04122e1276fb7ada73cf6c1939).
The existing [frame](../frame_rank_refinement/FrameRank.lean) and
[full-interval](../full_interval_slopes/FullInterval.lean) checks are
standalone Mathlib files.

## Reproduce the output

[result.txt](result.txt) concatenates stdout from Python 3.14.4 and
Lean 4.33.1 (commit `819816b2e0a3bf405af45ae5c7af2491d8f5bee6`),
with Mathlib `0df444a360eaa60ab8c11dca51a86af692955474`.
I used an existing installation at that revision. From the repository
root with the shared cache in the sibling Lake project `K7-Lean`,
the direct commands were

```bash
python3 -B audit/filtration_center_optimization/check.py
export LEAN_PATH=$(printf '%s:' ../K7-Lean/.lake/packages/*/.lake/build/lib/lean)
~/.elan/toolchains/leanprover--lean4---v4.33.1/bin/lean -DwarningAsError=true audit/filtration_center_optimization/FiltrationCenter.lean
```

Equivalently, set `root=$PWD` at the reconstruction root, then in a Lake
project with this Mathlib use

```bash
lake env lean -DwarningAsError=true "$root/audit/filtration_center_optimization/FiltrationCenter.lean"
```

All 18 theorems report only `propext`, `Classical.choice` and
`Quot.sound`. The [Lean file](FiltrationCenter.lean) proves the scalar
deficit and its weighted mean from a cap and a mean identity, the hinge
decomposition, the perspective and cell comparisons, monotonicity on
the tail, and existence of a globally minimizing candidate for any
finite normalized nonnegative weight system. It also proves the
balanced formula, monotonicity and concavity on the unit interval for
the radical, concavity and normalization of the clipped function, the
specialized minimum and both directions of the interior feasibility
test. The arithmetic lattice identities, rank and Jensen transfer,
endpoint discussion, optional chord, uniform implication and examples
are paper arguments. No archive modules or native theta data are inputs.

## Exact controls

[check.py](check.py) uses integers and fractions. For example
`Test(1, Q(3, 2)).optimize(Q(1, 4), [(1, Q(1, 4))])` returns the
signed minimum and the first minimizing candidate. A `Root(a,b)`
represents $a+\sqrt b$. To compare two such values first exchange them
if needed so $d=a_1-a_2\ge0$. Compare $d+\sqrt{b_1}$ with
$\sqrt{b_2}$ by squaring. If $e=b_2-b_1-d^2<0$ the left side wins,
otherwise compare $4d^2 b_1$ with $e^2$. This independent comparison
tests the guarded polynomial decision, including negative budgets.

The grid uses every eighth from 0 to 2, all triples with repetition
from $0,1/4,3/4,1$, two dimension vectors, two cutoffs, three initial
costs, three ratios, three moment errors and two trace fractions.
It includes every breakpoint, interior points and a tail beyond the
last breakpoint. The direct sum and the sorted prefix calculation
agree. No grid point beats the candidates. There are nonunique interior
minima, for example equal weights on $1,2$ with $q=H=2$, $J_0=3/4$
and exact moments give a flat minimum on $[1,2]$. This is a regression
check. The continuous result follows from the proof.

Controls also check strict slope counts, sign and scale in the mean,
truncation, the dimension-tail envelope, and removal of dimension
weights. With weights $3,1$ on $1/4,1/2$ and the scalar fixture's
other parameters the minimum is $1/8$ at $1/4$. Equal weights give
$1/16$ at $1/2$. Adding the displacement instead of subtracting it
fails the equality witnesses (it can still be a weaker upper bound).
The tight lower cutoff and mixed word thresholds are tested separately.
A second node with all margins zero rules out extrapolating the first
node's improvement. All sweeps are synthetic.

## Existing controls

The following Python checks passed from the reviewed checkout.

```bash
set -eo pipefail
python3 -B audit/period_integrality_cost/check_examples.py
python3 -B audit/full_interval_slopes/check_examples.py
d=audit/period_map_correspondence/negative_controls
for prefix in '' aux_hecke_ descent_; do
    python3 -B "$d/${prefix}check.py" | cmp - "$d/${prefix}result.txt"
done
```

The full-interval suite counted 13,790 projections (42 sharp with
both costs positive) and 6,561 repeated-column frames. The frame
and full-interval Lean files also compiled under the above cache with
warnings as errors. Separately, the local checkout of
[PR #51](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/pull/51)
at `68b96452cefc53d1865ccb9b17e6cf0a860debf3` reproduced its
`audit/period_map_rank_defect/check.py` receipt and compiled
`RankDefect.lean`. These files are outside the reviewed upstream tree.
All three existing Lean files reported only the same three axioms.

Prepared with OpenAI Codex. No independent specialist review is claimed.

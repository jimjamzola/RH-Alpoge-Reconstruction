# Auxiliary-prime spread in JustRH

This calculation applies to the words of one datum at one mesh point and
one shift in JustRH (§§7 and 15). It uses the two endpoints of the prime
interval in Proposition `prop:height-prime` (v), which is conditional on
the cited short-interval input (C9). The comparison applies to any choice
of primes in these intervals, including repeated primes. A singleton word
set has spread zero.

## Explicit comparison

For the actual dominant integral weight, the positive root factor is
`lambda_i^(0) - lambda_j^(0) + j - i = u_i - u_j`. The Weyl dimension is
therefore `V(u) / prod_(i<j)(j-i)`, where `V(u) = prod_(i<j)(u_i-u_j)`.
For example, the zero highest weight has dimension one even though its
unshifted Vandermonde vanishes.

- Adjacent interior gaps lie in `[1, 8 Delta)` because all gaps are
  positive integers and the nodes are spaced by `4 Delta`. There are
  `max(k-3, 0)` such pairs.
- At interior distance `d >= 2`, gaps lie strictly between
  `4 Delta (d-1)` and `4 Delta (d+1)`. With `max(k-2-d, 0)` pairs at each
  distance, the sum of the logarithmic ratio bounds is at most
  `2k(1 + log k)`, by `log(1+t) <= t` and the integral bound for the
  harmonic sum.
- The `2k-3` pairs touching an endpoint include `(1,k)` once. The top
  endpoints agree between words. Elsewhere the first coordinate moves by
  at most `4k Delta` and the last is fixed. Each interior coordinate
  moves by at most `4 Delta`. Thus the change of any endpoint gap is at
  most `8k Delta` and its smaller value is at least one. Its ratio in
  either direction is at most `1 + 8k Delta`, even for arbitrarily large
  common top endpoints. At `k=2` this is the only pair. At `k=4` the
  nonadjacent interior sum is empty.

Consequently `|log(V(u)/V(u'))| <= k B(k,Delta)`, where

```text
B(k,Delta) = log(8 Delta) + 2(1 + log k) + 2 log(1 + 8k Delta).
```

Since `1 + 8k Delta <= 9k Delta`, the right side defining `B` is at most
`log 8 + 2 + 2 log 9 + 4 log k + 3 log Delta`, hence at most
`10(1 + log k + log Delta)`.

By `prop:height-prime` (iii), `D^*` uses the common row parameters, fixed
nodes and row level. The column mass depends only on the field and rank.
The two fixed level primes supply `I_Pi` in (vi). The additional factor
`(T_u^k-1)^f` belongs to the full column dimension `n_u` in (vi) and is
word-dependent. The retained rank `d_u = rk N_u` from §§12–14 enters the
slope average. The scale `X_u` uses `d_u^*` as defined in §15. Consequently

```text
log X_u - log X_u' = -(1/(fk)) sum_rho log(V(u_rho)/V(u'_rho)).
```

The mass formula's evaluation is immaterial to this identity. There are
`f` embeddings, so the absolute value is at most `B(k,Delta)`.
`Gamma_0 = exp(C_Gamma m^5 f L)` is also common. The logarithmic
displacements above the lower endpoints lie in `(0, log(1+1/(fk))]`.
Their difference has absolute value at most the length of that interval.
Thus the prime spread is at most `B(k,Delta) + log(1+1/(fk))`. For
`x >= 1`, the arithmetic ranks give `k >= xm >= x`. Since `k >= 2`
and `Delta <= x^c_Delta`, one admissible coefficient of `log k` is
`11 + 10/log 2 + 10 c_Delta`. The bound is uniform in the remaining
common data, in the chosen shift, and in the size of the finite word set.

Without interlacing the distance-dependent lower gap bound can fail
even for a strictly decreasing word. If top endpoints are chosen
separately, their displacement can be arbitrarily large. If `Delta`
grows faster than polynomially, `log Delta` can no longer be bounded
by a fixed multiple of `log k` in the prescribed polynomial rank range.
Already at rank four a single adjacent factor can change from `1` to
`4 Delta` with the other factors comparable. If the upper interval
endpoint is dropped, an arbitrarily large multiplicative displacement
is consistent with the lower endpoint. In each case the indicated
estimate uses precisely the missing restriction.

The dependence on the word exponent also appears at growing even ranks.
Take one word with interior entries `v_i + 2 Delta + 1/2` and a second
with `v_i + 1/2` for even interior `i` and `v_(i-1) - 1/2` for odd
interior `i`. The first word has gaps `4 Delta` at the `(k-2)/2`
adjacent pairs with even first index, where the second word has gap
one. At the other adjacent interior pairs the first-to-second ratio is
at least `1/2`. For common top endpoints separated from the interiors
by at least `4k Delta`, the first-to-second endpoint ratios are also at
least `1/2`. The same holds away from the tops if the first entry is
common, since the two gaps to `-1/2` at index `i` are `v_i+2 Delta+1`
and at most `v_i+4 Delta`. The nonadjacent pairs can subtract at most
`2k(1+log k)` from the logarithm of the ratio. After division by `k`,
these allowed interlacing patterns give a lower bound
`((k-2)/(2k)) log(4 Delta) - 2(1+log k) - 3 log 2` on the log dimension
ratio. At polynomially growing `k` the term from `log Delta` can
therefore be arbitrarily large relative to `log k` as the fixed word
exponent increases. This control concerns the interlacing inequalities
and the dimension ratio.

## Earlier arguments and the pinned archive

Jimmie Adriazola's longer reconstruction, §15.6, already uses
distance-dependent Vandermonde factors and a harmonic sum in
`r4:R4:vand` and `r4:R4:weyl` for the *row-to-column* comparison.
The prime interval is in `r4:R4:Tu`, following `r4:R4:A6`. The
*column-to-column* prime spread is the last clause of (K7) and is an
input to `a8:prop:record` (vii). The base slopes occur separately in
(K8). The literature note on Thorner–Zaman accounts for the (C9)
short-interval input. [Long §15](../../manuscript/sec15_heights.tex),
[long §18](../../manuscript/sec18_assembly.tex),
[short-interval literature note](../../literature/S6-02-shortnorm.md).

In the Alpöge–Claude archive at `40e56bab026552e089d7afcfeff08d2defb9c005`,
the following declarations give the corresponding result for its family.

- `Formalism.BasicNotions.ColumnsAtT.Xu` and `.Tstar` define the centre.
  `Formalism.BasicNotions.D7.T_win` supplies both interval inequalities
  on the record, with a weak lower endpoint. `D7.GamP_eq` and
  `D7.Dstar_eq` supply the common factors. The last clause of
  `Formalism.MainNotions.ShortIntervalPrimes.division_rows_rational_lattice`
  states the corresponding prime-existence input for the two `GofA`
  primes and a positive centre with the indicated lower bound on its
  logarithm. [Centre](https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/LocalRingCardinality/DataKernels.lean#L157-L159),
  [record](https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/LocalRingCardinality/RhoDetPrimeEqMuTildeMulChiPow.lean#L153-L160),
  [prime-existence statement](https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/SharpRestriction/GlobalSchurBounds/ShortIntervalPrimes.lean#L315-L332).
- In `Formalism.MainNotions.StandardLattice`, `duStarU` is the mass,
  fixed level index and product of column dimensions. Its relation to
  the data of the record is `factDuStar_fam`, with `factDstar_fam` for the
  target. `vandermonde_variation_holds` proves the column and log-centre
  comparison from `DataA` on those records. It uses stronger gap and
  displacement inequalities in `log_vandermonde_variation_of_separated`
  and also cancels the common factors. [Dimension formula](https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/SharpRestriction/GlobalSchurBounds/GeneralLinearActions/GapAtLeast.lean#L82-L99),
  [record identities](https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/SharpRestriction/GlobalSchurBounds/StandardLattice.lean#L652-L661),
  [variation proof](https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/SharpRestriction/GlobalSchurBounds/GlobalRankLatticeProofs/LogVandermondeVariationGeneric.lean#L307).
- `Formalism.MainNotions.GlobalTheoryTheory.count_at_of` gives
  `Lnk.Count_at` with coefficient `max C 0 + 2` from the counting and
  Vandermonde bounds, `DataB`, the two dimension identities and the
  bound on `log GamP/(fk)`. Its last clause is the pairwise prime
  spread, proved from `T_win` and `GamP_eq`. `countF_fam` gives
  `Lnk.CountF` from `PartFiveFamilyBounds Fm`. The family quantifier
  is one constant and one threshold for all later scales and all
  family indices, with pairs of words compared only within each record.
  This supplies the role of `Count5` identified in passage ledger P50.
  [Record theorem](https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/SharpRestriction/GlobalSchurBounds/JointsL.lean#L20-L25),
  [family theorem](https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/SharpRestriction/GlobalSchurBounds/JointsL.lean#L1152-L1155),
  [family quantifier](https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/SharpRestriction/GlobalSchurBounds/QuadraticLogDerivCongr.lean#L252).

The matching order and proof structure are already present in the
archive. The JustRH proof follows directly from its printed weights and
intervals. A comparison of the two constructed families, including the
node-spacing issue in JustRH §7, belongs to the separate source
correspondence work in issue #38.

## Assembly and the fixed margin

Under `hyp:height-base`, the mean-slope estimate bounds
`-<mu^M_u>` by `O_epsilon(N_T a y (1+m/k))` with the positive weights
`rk N_u`. PR #36 bounds the maximal slope on the same base lattices
by `O_epsilon(N_T a y)` in the doubled slope convention. Since
`m/k <= 1/x`, `A <= 2 N_T a`, and the prescribed ranks give
`k <= 2 x^(9/2+10 epsilon)`, the prime contribution is
`O_(epsilon,c_Delta)(N_T a y)`. Here `log x <= x^epsilon/(e epsilon)`
for `x >= 1`. It follows that `0 <= V_M <= C N_T a y <= C y Bcal`.
As a check on the order needed for absorption, the coarser estimate
in `prop:height-prime` (iv), with (i) and (v), also gives
`O_epsilon(y (1+m^2/k))` for the prime spread on this datum.
The prescribed ranks bound `m^2/k`, and the interlacing argument
supplies the sharper logarithmic comparison in (K7).

Section 18 keeps (18.1) and uses the reduced budget in (18.2). For each
chosen `epsilon`, fix the word exponent `c_Delta`, the window constants,
the mesh exponent and the positive margin `delta_epsilon` before
choosing a sufficiently large window. With `C` the uniform error
constant after absorption, choose `Y` so that
`C Y^(-4 epsilon) <= delta_epsilon`. Every mesh point has `x >= Y`,
so the error fits within the margin there. The one pair `q,d` is
chosen for the window. The sets, weights and ranks can depend on the
mesh point, with one shift for all words and lifts there. The same
pointwise bound gives the perfect-power alternative of PR #37.

The primary estimate uses integral periods. Under their respective
hypotheses, the two rational-period variants pay `9 cbar - 8 c_min`
or `8 ellbar_int`. Either allowance can be budgeted explicitly or
absorbed when it is uniformly `O(y Bcal)`. Arithmetic realization,
integrality or the cost of clearing denominators, the target bound
on `s + mu_max(R)`, and simultaneous selection on arbitrarily large
windows remain open. The coefficient `9` comes from the existing
assembly argument. Issue #34 concerns a separate mean-slope estimate.
[Maximal slope, PR #36](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/pull/36),
[sparse sampling, PR #37](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/pull/37),
[mean slope, issue #34](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/issues/34).

## Exact controls

`python3 audit/auxiliary_prime_spread/check_examples.py` passed under
Python 3.14.4. The script tests 1,082,696 configurations in 24 suites,
using ranks 2, 4, 6 and 8 and spacings 1 and 2. Interior choices are
exhaustive. The two extreme first coordinates suffice away from the
tops by monotonicity. Two fixed pairs of endpoints test top geometry
at modest and very large sizes. The controls compare individual gaps,
Weyl factors and the extremal Vandermonde ratio by exact arithmetic.
Nine powered interval comparisons over synthetic dimensions check the
single interval allowance. Additional controls include a singleton,
separate changes to `D^*`, `I_Pi` and `Gamma_0`, and three boundary
scales for fixed-margin absorption. The asymptotic estimates are
proved by the inequalities above.

The source inspection used the passage ledger, source-name review and
the archive texts. Ten inspected files were compared byte for byte with
`git show` at the pinned archive revision. Prepared with OpenAI Codex
assistance. Verification used conventional proofs, exact calculations
and textual source inspection. Lean execution and independent review
remain outstanding for this contribution.

## Manuscript verification

The baseline `7bea127b6b8b9d5f87b9e92874d8de375eae4092`, the §15 change
alone, and the final patch were built in separate scratch directories.
With `latexmk` unavailable, each used pdfTeX 1.40.28 and BibTeX 0.99d
(TeX Live 2025/Debian) and the following sequence.

```sh
pdflatex -halt-on-error -interaction=nonstopmode main.tex
bibtex main
pdflatex -halt-on-error -interaction=nonstopmode main.tex
pdflatex -halt-on-error -interaction=nonstopmode main.tex
pdfinfo main.pdf
pdftotext -layout main.pdf main.txt
```

All three builds produced 79 pages. All 196 existing labels keep their
numbers and anchors, with 21 shifted page fields in the final build.
The assembly equation (18.1), budget (18.2), Hypothesis 18.3, Theorem
18.4, and sampling statements 2.7 and 2.8 keep their original numbers.
The bibliography output is byte-identical. The citation count drops
from 138 to 137 because §18's reference to (K7) as an outstanding
estimate is replaced by the reference to the proved §15 comparison.
Initial passes had transient reference and citation warnings. The
final LaTeX passes and the BibTeX logs have no warnings or box
diagnostics. The §15 passage, §18 budget and Theorem A were inspected
in the PDF text. `git diff --check` passed.

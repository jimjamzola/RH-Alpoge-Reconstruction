# A native basis pivot on one selected family

**Claim (paper deduction from the sources).** There is a selector as in
[#16's companion][zip] such that for each primitive character and each
sufficiently small positive $\varepsilon$ there is **one** constructed
family with the following property. For all sufficiently large $x$ and
every $i:Fm.Ix(x)$ put $D=Fm.D(x,i)$ and $L=Fm.L(x,i)$. Over the native
field $K=D.\mathrm{what}_2.\mathrm{LL}$,

$$
 \frac{\sum_u\operatorname{rk}_K(D.\mathrm{div}.\mathrm{Bk}\ u)}
      {\sum_u\dim_K(D.\mathrm{div}.\mathrm{Nu}\ u).V}\longrightarrow1
$$

uniformly in the indices. In particular at each such point there is a
witness of the following type.

~~~lean
∃ (u : D.what₂.Word) (j : (D.div.Nu u).ι) (k : D.div.RR.ι),
  D.div.Bk u ((D.div.Nu u).b j) (D.div.RR.b k) ≠ 0
~~~

This is a consequence of the archive and companion results taken as
given. It does not require an exported matrix. The displayed specialization
has **not** been compiled against the archive. The abstract
[Lean check](RankDefect.lean) covers the centered argument and the
last basis step.

## Select before projecting

The archive is [`40e56bab026552e089d7afcfeff08d2defb9c005`][archive],
`src` tree `b41b516b1f7baee4d83ced235ecc71fd43c97695`. I checked the
extracted sources used below against blobs at this pin. The downloaded
[#16 ZIP][zip] has SHA-256
`bc9f049eea7891aec1b506c44def04bc2dcb6f855d606d0037d3afc3e9af4dbf`.
See also the [declaration map][map], especially A05–09, R13–25 and
Z05–12. Companion file references below are under
`family-sources/NativeFamily/` unless otherwise indicated.

Use `Concrete.lean:114–132`, the proof of `exists_native_character_families`,
with one strengthening at its **last** application. Keep its `hRow`,
literature package `O`, `selected_hyps_of_literature O` giving
$(Q,Lk,h,hSel)$, `hGreen` and `hWin`. For each `ψ : PChar` use
`GChi ψ`, $3/2$, `supplyChi ψ (hWin ψ)` and `hypV_of_cls` exactly
there. In `retained_of_selected_hyps` (`LiveProducer.lean:154–179`)
take the final two arguments to be

~~~lean
(fun Fm CH => RawConditions Fm CH ∧ RealPlaceSecondLayerConditions Fm)
((rawConditions_closed h).and h.tie)
~~~

Indeed `Export.lean:24–42` and [`HypsAlt.tie`][tie] have the same
`Closed (GlobalTheory.Cp.D3 3 h.𝒜)` domain. `SelectedHyps.lean:42,107`
retains the latter from `hA.tie` by restriction. [`Closed.and`][cls]
takes the smaller epsilon cutoff and the supremum of the required
parameter bounds. `RetainedCore.lean:20–81` joins `extra` to the links
**before** applying `DesignExists`. Thus the original existential need
only be proved with this stronger payload. It would be invalid to attach
a new `Closed` conclusion to an arbitrary family already extracted from
the weaker existential, since its `Large` bounds may differ.

Fix the resulting $\varepsilon_1(\psi)>0$, then
$0<\varepsilon<\varepsilon_1(\psi)$, then $Fm,CH$ with `Evidence`
(constants $2,3,2,0$), `RawConditions`, the real-place condition and
`ConstructedOn`. The latter fixes one construction parameter $\kappa$
for all points. Dropping the extra conjunct gives the original #16
package, so `OpusHeavy/FamilyDictionaryJoin.lean:42–60` can still use
the same evidence. Fix one threshold at least $Fm.x1+1$ and the maximum
of all eventual thresholds below (including the small-error conditions)
before taking $x,i,u$. The estimates hold for **every** such $i$.
For actual points [`Win_unb` and `Ix_win`][core] give arbitrarily large
$x\in Fm.Win$ and a nonempty index type. Outside the window the universal
statement may be vacuous. No optimizing shift or `ChainTied` is used.

## Input and dependency check

The evidence numbers refer to `RetainedCore.lean`. The closed producers
are applied in `LiveProducer.lean:121–142` and `topDesWin_retained`.
All constants, types and bounds below refer to that one record.

| Input | Producer and guards | Use |
| --- | --- | --- |
| [`ChosenE`][chosen], E4 | [`designExists_of_tuSize_aux4n_litThin`][design] uses the selected duty and rank ties, class-number formula, size and thin inputs. [`chosenProviso_min`][pr] uses $\exp(1)\le3$. Unpack `ChosenE` then the last two components of `Chosen`. | `ChosenProviso Fm 3` discharges the guard of `LinkS_at`. `ChosenCode Fm 3 CH` bounds $D^*/\Delta_S$. |
| [`LinkS`][gram], E15 | [`link_alt_alt_bis`][producer] uses spectral ties, decay, finite row dimension, type, nongeneric, main and loop bounds, residual, selected and counting inputs, then E5 `TuSize`. | Ordered mixed and full diagonal bounds for `matKF_of`, and an ambient dimension bound used separately. E14 `LinkG` estimates local gains. |
| [`LinkDIV`][inputs], E17 | E11 `LinkDIVt` from the division kernel bridge with E5 and E6 `DGamSize`, applied to E8 `LinkEta` and E13 `DIVinN`. The latter uses `HypV`, positive epsilon, E7 `LinkN` and E10 `SmallLevelRankEq`. The bridge combines [remaining division bounds][br], the selected row, twist, point and complement inputs. | Clause 4 of `LinkDIV_at` gives `BesselId`, including `BuRational`. Clause 6 is guarded by nonvanishing and is unused. See also `existing/R4/original.lean:115–145` in #16. |
| [`LinkIRR`][inputs], E9 | [`closed_linkIRR_of_join_count`][irr] uses `Green`, the selected labels, injectivity, join and count estimates. | Row loss and row cardinality in `matS_at_of`. |
| `RamShareF` | The extra [real-place condition][forms] gives the level-zero forms and finite characters. [`lvlF_of_ties`][lvl] uses E5 for the eventual setting, free branch and local lattice results. [`ramRankF_min`][rr] takes the first [rank equality][ratio] in `J.LvlF`. | [`ramShareF_of`][ram] uses E5 and this `RamRankF` to bound every retained loss. E12 `J.MuRank` alone says only that lattice ranks are positive. |

This is extraction from a substantial existing package. For example
[`link_gl`][gl] produces both a rank input and a global implication.
The proof here does not invoke that implication, a period mean slope,
or the conclusion of the global chain. The local slope statements in
`LvlWire` concern ramified level-zero lattices. The exact dimension
formula is upstream of the period frame argument. The separate
`slope_lemma_division_side` is unnecessary. The inputs used here have
no premise asserting a live `Bk`. The archived [`FrameLA1`][hn] gives
joint corank from discarded dimensions, and [`RamLin`][rl] supplies
compressed moments with extra smallness assumptions. I found no prior
individual rank sum or selected basis pivot in the inspected route.
As in §13, a joint rank argument alone would suffice for existence
once the moment and dimension comparisons below have been obtained.

## From native rows to the matrices

Use $d_u=\#(D.\mathrm{div}.\mathrm{Nu}\ u).\iota=(D.\mathrm{mem}\ u).A.du$,
$n_u=D.duS\ u$, $D'=D.\mathrm{what}_2.Dall$,
$D_r=D.\mathrm{what}_2.Drows=\#D.\mathrm{div}.RR.\iota$,
$D^*=D.\mathrm{what}_2.Dstar$. Here $D$ denotes a record and $D_r$
plays the role of the row dimension in the [finite lemma](README.md).
The equalities use `NuV_finrank`, `RRV_finrank` and cardinalities of
bases in [`matS_at_of`][mat]. The native [basis fields][basis] give
complex bases via `jN` and `jEE`.

By `BesselId` there is a single complex linear isometry equivalence $V$
on `EE`, and for each word an isometry equivalence $U_u$ on `Mu u`
and $a_u\ne0$ such that

$$
 \mathrm{Bu}_u(\phi,F)=a_u\,\mathrm{besS}_u(U_u\phi,VF).
$$

[`BuRational`][scalar] identifies the left side on `jN` and `jEE` with
`embLL` of the rational bilinear form. In `besS` the conjugate-linear
`sEE` enters the conjugate-linear first inner-product slot. Thus the
row variable is linear. [`exists_rowBasis` and `vr_gram`][vr] extend
the transformed orthonormal rows to one ambient basis and give isometric
column matrices. In [`block_eq`][block] the row change is the ordinary
transpose of the basis matrix, and the column change includes $a_u^{-1}$.
`blockReal_at_of` maps the equality by identity or conjugation according
to the infinite place over `embLL`. This preserves determinants being
nonzero, Gram identities and Hilbert–Schmidt norms. No extra adjoint
is applied to the linear dual.

For precision, put $s=\exp(-x^{\varepsilon/8})$.
[`matKF_of`][mk] takes $Fm,2,CH,3$, positivity of $3$, E15,
`ChosenProviso` and E17. It proves [`MatKF`][mat], namely eventually
for all $x,i$ there exist $-1\le\eta_0\le s$, $e_0\ge0$,
$\sqrt{e_0}\le s$ and `MatK_at (Fm.D x i) η0 e0`. Its proof takes
the maximum of the mixed error and zero, proves $n_u>0$ from the
proviso and uses $e_0<1$ on full diagonals to force positive unfolding
constants. [`matK_at_of`][norm] takes $\gamma_u=1/\mathrm{c0}_u$.
Writing $M_u$ for the matrix of `Bk u` in the source and dual row
bases, the pointwise witnesses include one place $v$, invertible
$Y',Y_u$, $\gamma_u>0$ and

$$
 \mathrm{Ball}_u=B^f_u V^r_u,\qquad (V^r_u)^*V^r_u=I,\qquad
 \rho\,\mathrm{Ball}_u=(Y')^{-1}v(M_u)Y_u ,
$$

where $\rho$ takes the `Sum.inl` rows of
`D.div.RR.ι ⊕ Fin (D.what₂.Dall - D.what₂.Drows)`. Its dimension is
checked below. [`KpG, KdG`][weights] are the Gram blocks of
$F_u=\sqrt{\gamma_u}B^f_u$ and [`hsSq`][hs] is the sum of squared
entry norms. Thus for $u\ne w$,

$$
 \|F_u^*F_w\|_{\rm HS}^2\le(1+\eta_0)n_un_w/D^*,\qquad
 \|F_u^*F_u-I\|_{\rm HS}^2\le e_0 n_u .
$$

Take $A_u=F_u V^r_u$, $B_u=(Y')^{-1}v(M_u)$ and $I_u=Y_u$.
Then $\rho A_u=\sqrt{\gamma_u}B_u I_u$. The $B_u$ have the native
ranks by invertibility and preservation of nonzero minors under field
embedding. This use of `MatKF` needs separate proofs for both row size
and the retained fraction.

## Dimensions and strictness

1. $D^*>0$ follows from `Dstar_eq` at `D.u₀` and `A.Dstar_pos`.
   With $\Gamma=\mathrm{GamL}(L)=\mathrm{GamOf}(L)>0$, E4 gives
   $1/3\le n_u\Gamma^2/D^*\le3$ for **every** word. Also
   $\#W\ge3\Gamma^2 x^{CH}$ by `ChCode_at` and `Fm.L_x`. Hence
   $\Delta_S=\sum n_u\ge D^* x^{CH}$ and $\lambda\le x^{-CH}\le1$.
   E3 only promises $CH\ge0$. This proof does not require decay of $\lambda$.
2. Apply E15's `LinkS_at` to the same proviso. Its last bound gives
   $D'\le(1+\eta_1)D^*\le(1+s)D^*$ even if $\eta_1$ is negative.
   [`dall_pos`][pos] uses $n_{u_0}>0$ and diagonal error $<1$ to
   exclude $D'=0$. E9 and [`D_eq`][rows] give
   $D_r=(1-\delta)D'$ with
   $0\le\delta=\mathrm{delp}\le b_x=\exp(-x^{Fm.ez/7})$.
   [`Fm.L_ez`][ez] and [`Scale.ez_pos`][scale] at an index from
   `Ix_zero` give $Fm.ez>0$. Thus $1\le D_r\le D'$ and the ambient
   sum index above has size exactly $D'$.
3. The ramified rank identity is
   $d_u=n_u(1-1/(T_u-1))^{D.R.f}$. The cited `RamShareF` gives
   $n_u-d_u\le d_e n_u$ with $0\le d_e\le s^2$, and the isometry
   gives $d_u\le n_u$. Thus $0<(1-s^2)n_u\le d_u$ and
   $1-s^2\le\vartheta=\Delta/\Delta_S\le1$.
4. Sum the mixed bound over ordered distinct words. Apply (3) of the
   [compression calculation](README.md#printed-application) with
   $\alpha=\beta=s$, $\tau=s$. These common upper envelopes allow
   different existential error witnesses in E15 and `MatKF`.
   We obtain $e=s^2/\vartheta=o(1)$ and $0\le\eta\le1+o(1)$.
   For an explicit margin take $s\le1/32$ and $b_x<1/3$. Then
   $\vartheta\ge31/32$ and $\sqrt e\le1/31$, so (3) gives
   $1+\eta\le(33/32)(31/30)^2((33/32)(32/31)^2+(32/31)^3)=22517/9300<3$.
   In particular $e\le1/4$, $\eta<2$,
   $\delta<1/(1+\eta)$ and $q\le b_x+\sqrt{2b_x}\to0$.
   Equation (2) of the finite lemma gives $r\to0$ uniformly. Moreover
   $d_{\max}/d_{\min}\le9/(1-s^2)$ by steps 1 and 3. Consequently
   the **fraction of zero words** is at most $9R(e,q)/(1-s^2)=o(1)$.

## What the pivot establishes

The word type contains `D.u₀` and $\Delta>0$. Since $R<1$, at least
one native map is nonzero. If every basis entry were zero, linearity
first in the rows and then in the source would kill each map. This is
`basisWitness` with `b u = (D.div.Nu u).b` and `c = D.div.RR.b`.
It gives the dependent indices above without specifying the word.

By `BuRational`, `(Fm.ties x i).bu_def` and #16's
`bk_full_native_composite`, the embedded entry is the nonzero native
composite of [#46, (2)][pivot]. In the constructed base realization
it therefore gives a nonzero class sum in **(3)** there, evaluated on
these native basis inputs. The raw `PeriodClassSumWeyl` estimate allows
zeros and was not used for nonvanishing. To call this entry $n_*$
in printed coordinates still requires the field and frame transports
of #46. Neither a computed index nor a nonzero printed $p_*$ follows.
The mixed identities (5), the printed terminal evaluation (4), the
field of the ratio, the finite inclusions and the metric and budget
comparisons remain open. No conclusion singles out `D.u₀`.

[archive]: https://github.com/leanprover-community/riemann-hypothesis/tree/40e56bab026552e089d7afcfeff08d2defb9c005/src
[zip]: https://github.com/user-attachments/files/35918169/BK-NU-CC-issue16.zip
[map]: ../period_map_correspondence/declaration_map.tsv
[pivot]: ../period_map_correspondence/period_map_descent.md
[tie]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Development/AutomorphicArithmetic/ThetaCorrespondence/ThetaPairLifts/ThirdPlaceSeries/Hyps.lean#L22-L90
[cls]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/SharpRestriction/ParamsHeightRankConstant.lean#L138-L190
[core]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/SharpRestriction/FamCore.lean#L71-L92
[ez]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/SharpRestriction/FamCore.lean#L149-L153
[scale]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/LocalRingCardinality/DataParams₂.lean#L22-L25
[chosen]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/SharpRestriction/GlobalSchurBounds/Chosen.lean#L52-L86
[design]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Development/AutomorphicArithmetic/ThetaCorrespondence/ThetaPairLifts/ThirdPlaceSeries/LinkEx.lean#L15-L38
[pr]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/SharpRestriction/GlobalSchurBounds/TheoremThreeFamilyOfFormalDegreeInput.lean#L58-L79
[irr]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Development/AutomorphicArithmetic/ThetaCorrespondence/ThetaPairLifts/ThirdPlaceSeries/LinkIrr.lean#L22-L44
[inputs]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/SharpRestriction/GlobalTheoremInputs.lean#L49-L95
[gram]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/SharpRestriction/GlobalTheoremInputs.lean#L122-L157
[producer]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Development/AutomorphicArithmetic/ThetaCorrespondence/ThetaPairLifts/ThirdPlaceSeries/LinkAltAltBis.lean#L16-L48
[br]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Development/AutomorphicArithmetic/ThetaCorrespondence/ThetaPairLifts/ThirdPlaceSeries/LinkBrest.lean#L18-L35
[lvl]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/LocalToGlobal/Divisibility/DivisibilityRemainder/NoColumnCase/LvlWire.lean#L15-L31
[forms]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/SharpRestriction/GlobalSchurBounds/LinkTied.lean#L51-L67
[rr]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/SharpRestriction/GlobalSchurBounds/LinkMin.lean#L638-L664
[ratio]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/SharpRestriction/GlobalSchurBounds/LinkMin.lean#L463-L473
[ram]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/SharpRestriction/GlobalSchurBounds/TopDensityNGeSixteen.lean#L891-L986
[rows]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/LocalRingCardinality/DataRows.lean#L65-L72
[scalar]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/LocalRingCardinality/RhoDetPrimeEqMuTildeMulChiPow.lean#L353-L365
[basis]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/LocalRingCardinality/RhoDetPrimeEqMuTildeMulChiPow.lean#L185-L191
[block]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/SharpRestriction/GlobalSchurBounds/TopDensityNGeSixteen.lean#L1245-L1311
[vr]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/SharpRestriction/GlobalSchurBounds/TopDensityNGeSixteen.lean#L1109-L1244
[mat]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/SharpRestriction/GlobalSchurBounds/TopDensityNGeSixteen.lean#L807-L884
[mk]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/SharpRestriction/GlobalSchurBounds/TopDensityNGeSixteen.lean#L1348-L1395
[norm]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/SharpRestriction/GlobalSchurBounds/TopDensityNGeSixteen.lean#L1004-L1107
[pos]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/SharpRestriction/GlobalSchurBounds/TopDensityNGeSixteen.lean#L1403-L1470
[weights]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/SizeWindowBrackets/FrameTraceRatioFinEquiv.lean#L15-L35
[hs]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/SizeWindowBrackets/TraceSquareAndDiagBounds.lean#L10-L14
[rl]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/SizeWindowBrackets/FrameTraceRatioFinEquiv.lean#L149-L161
[gl]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Development/AbelianVarietyTheory/Proofs/GlobalInterpolation/LinkGl.lean#L14-L31
[hn]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/HarderNarasimhan/StatementFrameF.lean#L11-L25

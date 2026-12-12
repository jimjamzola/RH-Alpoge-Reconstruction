# JustRH 13.1 — Descent of the prescribed period map up to a scalar

**Verdict as of 12 December 2026.** This audit gives a conditional reduction of Hypothesis 13.1. The archive gives an exact, normalized native class sum on the word chain and its projected base rows. The printed composite is specified by §7 and long Eq. (15.5). Its evaluation after the scaled branching map in long Theorem 15.51 remains unspecified on those inputs. The findings below concern missing comparisons. There is no counterexample for a selected word. [JustRH §7][chain] · [Long Eq. (15.5)][longchain] · [Long Theorem 15.51][longend] · [Issue #16][i16]

| Claim | Scope and verdict | Strongest evidence and remaining premise |
| --- | --- | --- |
| Common scalar on the actual image | **Open** for every printed word compared with the native selection below, even above the common threshold $x_0$. The native formula holds for all native words there. | `bk_full_native_composite` and `PerIn.per` give the native values. The field and coordinate ties and the printed evaluation in (4), or the independent §14 bridge, are missing. |
| Descent to the specified $F$ | **Conditional** for every matched word above $x_0$. No nonzero printed word has a certified factor in $F$. | The native pivot is in $\sigma(F)$ under the rational transports. After the mixed identities, $p_*$ must belong to $\sigma(F)$, or the printed zero case must be proved directly. |
| Principal fractional ideal | **Open** for every nonzero printed/native pair above $x_0$. | Once $\eta_u=\sigma^{-1}(p_*/n_*)$ exists, the finite valuations determine $(\eta_u)$. The evaluation bound in Theorem 15.51 supplies neither this value nor its ideal. |
| Remaining obligations for 13.1 | **Conditional** for all matched words above $x_0$. Zero printed words meet both arithmetic clauses directly. | `LinkDIV_at` gives native integrality and a guarded native norm bound. The printed local source and row tests, metric comparison over all embeddings, and the §15 allowance are still required for nonzero words. |

## Selected family and rational frames

The Arithmon fork has `origin` = `Arithmon/RH-Alpoge-Reconstruction` and `upstream` = `jimjamzola/RH-Alpoge-Reconstruction`. The comparison started from a clean worktree on branch `agent/trace-period-map-descent`. Fetching `upstream main` resolved to the runbook pin `0d00545a70a6a32979f623f55e9ee24f585c9d48`, with an empty diff from that pin in `JustRH manuscript audit/period_map_correspondence review literature`. The Lean source pin is `40e56bab026552e089d7afcfeff08d2defb9c005` (source tree `b41b516b1f7baee4d83ced235ecc71fd43c97695`). The attachment and companion coordinates below are indexed by [the provenance table](source_provenance.tsv) and [the declaration map](declaration_map.tsv). [PR #44][pr44] · [PR #45][pr45]

Use the selector $(Q,Lk,h)$ of `JustRH.NativeFamily.exists_native_character_families` and its `IsSel` witness. For each primitive Dirichlet character $\psi_0:\texttt{PChar}$ take the supplied $\varepsilon_1(\psi_0)>0$, then $0<\varepsilon<\varepsilon_1$ and the resulting $Fm,CH$ with `Evidence` for the character class `(GChi ψ₀).cls (3 / 2)`, `RawConditions` and `ConstructedOn`. This is the existential family used in `exists_constructed_families_with_identified_period_maps`. No particular numerical character or mesh point is needed or identified by the companion. On this *same* family take $x_0=\max(Fm.x1+1,x_{\rm DIV},x_{\rm per},x_\Gamma)$, where the three thresholds come from evidence clause 17 (`LinkDIV`), raw `PeriodClassSumWeyl` and, for the ordinary-place comparison, retained `DGamDvdF`. A printed-to-native comparison would have to provide its own uniform starting threshold, included in this maximum before taking $x\ge x_0$, the shift $i:Fm.Ix(x)$ and the word $u:D.\mathrm{what}_2.\mathrm{Word}$, where $D=Fm.D(x,i)$ and $L=Fm.L(x,i)$. Reuse the printed mesh point, $T,T_2$, the shift $u_0$, the weights, levels, prime labels and full word set through a dictionary at that point. A match with the standard record also requires the node-spacing guard of Remark 7.1, in particular $c_h\ge755$. Meeting that guard leaves the weights and local choices to be matched. [#16 family join, lines 42–60][zip] · [Family scope in #44](README.md#baseline-and-family) · [JustRH §7][spacing]

The following are comparison hypotheses. Write $K_n=D.\mathrm{what}_2.\mathrm{LL}$ for the native coefficient field, distinct in role from the printed unitary CM field $E$ and its quadratic subfield $\mathbb Q(\sqrt{-d})$. Identify the printed coefficient field $F$ (long §15 calls it $\mathbb L$) by an isomorphism $\alpha:F\to K_n$ compatible with the embeddings on the CM data. Take $\sigma=\mathrm{embLL}\circ\alpha$ as the distinguished embedding. Put $X_F=F\otimes_{\mathcal O_F}N_u$ (the ramified source generic fiber, with the selected type at $T_u$ as in §14), $R_F=F\otimes_{\mathcal O_F}R$ (the common projected row space), and take $\alpha$-semilinear isomorphisms
$$
 J_0:X_F\longrightarrow(D.\mathrm{div}.\mathrm{Nu}\,u).V,\qquad
 J_R:R_F\longrightarrow D.\mathrm{div}.\mathrm{RR}.V.
$$
Here $J_R$ is fixed at the point, common to the words. Its dual transport is $\ell\mapsto\alpha\circ\ell\circ J_R^{-1}$. These must identify the actual spaces and their geometric embeddings. Choosing new frames to fit a period matrix would change the comparison. In these transports the rational bilinear form is
$$
 b^n_u(x,r)=\alpha^{-1}((D.\mathrm{div}.\mathrm{Bk}\,u)(J_0x)(J_Rr)).
 \tag{1}
$$
Write $n$ for its complex extension and $p$ for the printed composite at $\sigma$, both functionals on $X_\mathbb C\otimes R_\mathbb C$. The native basis witnesses `jN_basis` and `jEE_basis` identify the complex scalar extensions with `Mu u` and `EE`. A matrix of $p$ in these frames initially has complex entries. [Long §15][longchain] · [JustRH §§13–14][period] · [Native basis and rationality fields][nativebasis] · [I1 transport](unresolved_interfaces.md#i1--map-and-terminal-normalization)

## The two composites

Write $C^n=(D.\mathrm{mem}\,u).C$, $P^n=(D.\mathrm{mem}\,u).P$. The right side of the #16 companion `JustRH.BkNuCc.bk_full_native_composite` at $\phi=J_0x$, $r_n=J_Rr$ is
$$
 P^n.\mathrm{period}
 \left(P^n.\mathrm{lowerMap}\left(P^n.\mathrm{evz}\left(
   C^n.\mathrm{col}\left((D.\mathrm{fm}\,u).\mathrm{emb}\,0\,(D.\mathrm{nuIn}\,u\,\phi)\right)
 \right)\right)\right)
 \left((D.\mathrm{eMt}\,u)^{-1}
   D.\mathrm{what}_2.\mathrm{sec}\,D.\mathrm{what}_2.\mu_0\,(D.\mathrm{jEE}\,r_n)\right).
 \tag{2}
$$
Call the terminal column inside `evz` $z_n(x)$, and the argument in the second parentheses $q_n(r)$. These formulas on rational inputs extend complex-linearly. In the companion, `BuRational` rewrites $\mathrm{embLL}(Bk\,u\,\phi\,r_n)$ as `Bu` on `jN` and `jEE`. `Rows.BuDefQ` rewrites `Bu` as the base `perCol` on the orthogonal section. `perCol_base_eq_PtilCol`, `nuIn_jN` and the definitions of `PtilCol` and `Ptil` give (2). The native `sec` is the orthogonal projection onto the image of the good subspace $Q_{\mu_0}=V^0_{\mu_0}\cap(\ker\iota|_{V^0_{\mu_0}})^\perp$, followed by the inverse of `iotaQ` there. It is complex linear. A different lift of the projected row needs a vanishing-on-kernel argument on the relevant columns. On the selected family `native_period_maps_of_evidence` gives `BuRational` by the `LinkDIV` projection, and `(Fm.ties x i).bu_def` gives `BuDefQ` for the same `Rows.Data`. The selected native producer `RatFullPt.buRational_of` uses the same tie. These producer statements supply proofs for the selected records. `BuDefQ` and the fields of `PeriodMap` alone describe the data they require. [#16, NativeComposite.lean, lines 12–21][zip] · [Native row section][section] · [Native chain and period definitions][kernel] · [Declarations A05–A09, R21–R23, Z08–Z11](declaration_map.tsv)

**Stage ties.** Let $a_0^p$ include $X_\mathbb C$ in the printed level-zero space and let $z_p=K^p_m\cdots K^p_1a_0^p$. Hypothesize class bijections $\theta_j$ and stabilizer-equivariant coefficient transports $S_{j,c}$ on the representative invariant fibers. They induce $J_j^{\rm st}$ by $(J_j^{\rm st}f)(\theta_jc)=S_{j,c}f(c)$. Thus $J_j^{\rm st}$ is an isomorphism onto the corresponding native invariant function space. For comparison with the ambient native functions, use the inclusion of that invariant space and require the native maps to preserve it on these inputs. At level zero require $J_0^{\rm st}a_0^p=(D.\mathrm{fm}\,u).\mathrm{emb}\,0\circ D.\mathrm{nuIn}\,u\circ J_0$ after scalar extension. At each step require matching stabilizer orders and
$$
 S_{j,d} A^p_j(d,c)=C^n.\mathrm{Kmap}(j-1)(\theta_{j-1}c,\theta_jd)\,S_{j-1,c}.
$$
The printed entry uses the CM period lattice, finite translate combination, substitution by $YD$, normalized derivatives, projection and determinant ideles. Its source and target twist exponents are $-d_\rho,-d'_\rho$ with $d_\rho=n_\rho+N_j/2-e_\rho$ and $d'_\rho=N_{j-1}/2-e_\rho$. The native entry applies `sharp`, `unf` and `divDe` with the product of the two `rhoDet` factors. In an adelic class chart the volume and the character choices belong in the entry normalization, before the inverse stabilizer weight. In particular, §11's valuations of the extended step characters leave their values at representatives to be matched. The finite sum in `kerOpM` and `eq:chain-class-sum` then gives $J_j^{\rm st}K^p_j=K^n_{j-1}J_{j-1}^{\rm st}$ by substituting the entry equation and reindexing. Induction gives $J_m^{\rm st}z_p=z_n$ on $X_\mathbb C$. This proves both images match under transport with those ties. $W_u=\mathrm{im}(z_n)$ lies in the native terminal functions and $P^n.\mathrm{lowerMap}\,P^n.\mathrm{evz}(W_u)$ is the smaller lowered image. Terminal pairing identities are needed only there, with the actual row arguments. A direct identity on $X_\mathbb C\otimes R_\mathbb C$ would also suffice. [JustRH §7][chain] · [Native kernel][kernel] · [#16 entries 4–12][zip] · [Stage equations in I1](unresolved_interfaces.md#i1--map-and-terminal-normalization)

**Native terminal evaluation.** At the constructed base tuple, `TC.cols.mem` uses `I.per l u I.mu0`, which specializes `PerIn.per` to $Q=I.\mathrm{perIn}\,u\,I.\mu_0$ (here $Q$ is the period record, independent of the name of the family selector). This is an explicit formula beyond the abstract `PeriodMap.period` field. With $c\in Q.S'.\mathrm{Cl}$, use $\mathrm{tilPt}(c)$ and its top class $\mathrm{tilC}(c)$ to restrict the column, then `trTo` from its representative to the lifted point. This change uses the representative's frame and level character. Use `polOf` with the top determinant shift, then the native branching map
$$
 \mathrm{br}^n=\left(\prod_{\tau}\mathrm{embAt}(\mathrm{embLL},\mathrm{emb},\tau,Q.\mathrm{tz})^{-n_{{\rm Br},\tau}}\right)\mathrm{Br.brStdP},
 \qquad Q.\mathrm{tz}=\overline{\pi_T(u)} .
$$
Here the exponents are the differences of sums of the top and shifted row weights. `brStdP` is the last-coordinate coefficient operator followed by `projVV` and multiplied by $\prod_\tau c_{{\rm Br},\tau}\kappa_{{\rm Br},\tau}$, with the mixed minors in `xiBr` and the extremal norm ratio in `kapBr`. The native chosen $\mathrm{tz}$ satisfies $\overline{\mathrm{tz}}\mathrm{tz}=T_u$ in the selected model. Let $L_c(z)$ be the resulting lowered polynomial as read back by the lower `polOf` after `fnOf` in `PerIn.per`. This notation keeps the full determinant and frame conversions. Let $G_c(r)=Q.\mathrm{rd}(q_n(r))(c)$, evaluation at the base representative. Then
$$
 n(x,r)=\sum_{c\in Q.S'.\mathrm{Cl}}
   |\mathrm{Stab}(c)|^{-1}\,
   \mathrm{pairB}_{Q.\mathrm{sgT}}\big(L_c(z_n(x)),G_c(r)\big).
 \tag{3}
$$
`pairB` is the bilinear factorial-weighted monomial pairing divided by the product of the lower extremal norms `extNormB`. Its monomial summands have no coefficient conjugation. `PerIn.per` contains no further overall Haar volume multiplier. In the retained integrality proof, `PerDec0At` instead isolates a class via `resC` and multiplies that Petersson contribution by the class order in `pcL`. `admissiblePeriodZero_of_classPeriodDecomposition` divides each such coefficient by the same order and adds. `perDec0At_std` proves its coefficient integrality from the selected row-integral data and the form ties. `RawConditions` retains the *consequence* `PeriodClassSumWeyl` through `h.aPer0`. This predicate, with `DGamDef`, bounds the native terminal pairing on `ptLat.L` against `Mtilde μ₀ ∩ V0 μ₀`, with zeros allowed. It supplies neither printed coefficients nor a pivot on the composite. [Construction of the base period][nativebuilt] · [Native endpoint][nativeend] · [Native branching][br] · [Bilinear Fock pairing][fock] · [Class coefficient and integral sum][pc] · [Selected class integrality proof][pcaudit] · [#16, Export.lean, lines 24–41][zip]

**Printed terminal evaluation.** JustRH §7 uses $p(x,r)=(P_u z_p(x))(r)$. Long Eq. (15.5) gives the same order, and long Theorem 15.51 assumes a bounded evaluation after the product of scaled branching maps $\mathrm{br}_t=t^{-n_{\rm Br}}\mathrm{br}$, with $\bar t g t=T_u$ and $\mathrm{br}(\xi_{\rm Br})=c_{\rm Br}\kappa_{\rm Br}\mathrm{hw}$. The theorem specifies an operator-norm bound, leaving the explicit $\xi_{\rm Br}$ and the evaluation construction unwritten there. The equation for $\bar t g t$ controls magnitude. Matching $\mathrm{br}_t$ to the native map also requires the actual $t$ in the chosen coordinates, the determinant shifts, the branching coefficient and the class restriction/translation. For example, with all other terms fixed, replacing $t$ by $\omega t$ with $|\omega|=1$ multiplies the local lowering by $\omega^{-n_{\rm Br}}$. A phase or a volume cancels in a proportionality proof only after its action on the compared inputs has been determined. [JustRH §7][chain] · [Long Eq. (15.5)][longchain] · [Long Theorem 15.51][longend] · [Native scaling][nativeend]

**First unsupported endpoint equality.** Even giving the field, stage and row transports above, let $E^p_u$ denote the evaluation *after* printed branching, paired with the prescribed row, and let $\mathbf{br}^p_u(z)$ denote the full printed lowered class data after the required class restrictions. The value to supply is
$$
 E^p_u\big(\mathbf{br}^p_u(z_p(x)),r\big)
 =
 \lambda_u\sum_{c\in Q.S'.\mathrm{Cl}}|\mathrm{Stab}(c)|^{-1}
   \mathrm{pairB}_{Q.\mathrm{sgT}}\big(L_c(z_n(x)),G_c(r)\big)
 \qquad (x\in X_F,\ r\in R_F).
 \tag{4}
$$
The missing term is the left-hand evaluation on the *lowered representative components of the prescribed chain* against the projected base row corresponding to $q_n(r)$, including its class weights, any remaining volume, and the coefficient pairing relative to `extNormB`. A single compatible identification of the lowered data and of those weighted coefficient pairings would prove (4) by summing. For example, suppose all other normalizations match, the only branching difference is replacing the native scale $t_\tau^n=\mathrm{embAt}(\mathrm{embLL},\mathrm{emb},\tau,Q.\mathrm{tz})$ by a class-independent $t_\tau^p$, and the weighted printed evaluation on the identified lowered space is $d_u$ times the native one. Bilinearity of (3) then gives
$$
 \lambda_u=d_u\prod_\tau(t_\tau^p/t_\tau^n)^{-n_{{\rm Br},\tau}}
$$
on the full tensor product. This specialization requires the evaluation comparison for all projected rows, and neither its $d_u$ nor the printed scales in these coordinates are supplied by the height bound. The aggregate equality could also hold without termwise equality. Long §14 (D2) calls the endpoint `tail` on the leading row map and the terminal column, and the base-row argument gives its comparison with the rational map *for the selected realization*. It supplies no tie identifying the independently prescribed short §7 evaluation with that `tail`. The current issue discussion (#1, #16, #38), PRs #27, #44, #45, #16's `DEFINITIONS-AND-USES.md` §1 and #38's row 05 and Bessel worked example give the native identity, conventions or comparison hypotheses. In those sources I located neither (4) nor a printed evaluation at a proved nonzero native pivot. [Long §14, (D2) and base rows][longrows] · [Issue #1][i1] · [Issue #16][i16] · [Issue #38 and supplement][i38] · [PR #27][pr27]

## The class-data scalar and its scope

For a fixed selected datum and word, the candidate seesaw realization is `FamilyCharacter W u`. Its `t` is indexed by $s:W.P.T$, mapped by `W.P.I.tup` to the chain tuples, with base $\mu_0$ for (2). The native terminal input $\psi$ in `PerX` is a ramified column of the selected `(t s).Ram n` at $n=D.R.m$, in this application the output of the word chain after its native tuple transport. It is distinct from $\psi_0$ and the unipotent character in JustRH §14. The input $F_{\rm top}:(t s).CT$ is a leading row map, read on the base as the appropriate form in `Mt`. `LeadingReadAt` and `ReadsCoefficients` give the row realization. At the base, `tailCoefficient` uses `Ptil` on the transported column and the inverse `eMt` on the chosen read row. Identifying that read row with the section row in (2), or proving its period agrees there, is part of the projected row comparison when using these coordinates. For the native class-data construction, `clsPinD_of_famCol_of_trueW` supplies a common `RealD` and derives a class chart for each tuple from the valid package, standard forms, leading read, row condition and family column condition. [Selected tuple and tail definitions][tailco] · [Class-data producer][clsproducer]

In `perX_of_clsPinD` the common realization $\rho$ is fixed first. The proof takes $n$, $h:n=D.R.m$, a column test frame $y$, and a top test vector $v$. It gets a scalar $a=a(\rho,n,y,v)$ from `unitaryAverage_translate_eq_smul_branchingMap` on the indicated representation subspaces before introducing $s,\psi,F_{\rm top}$. The nonzero test is for $\rho.\mathrm{low}\,n\,h$ on `ValC`. For the fixed $y,v$, the proof then sums over **all** last character blocks $\beta:(t s).\mathrm{Ch}\,n$ and class representatives $c'$ for that tuple, with the same $a$. The term is $\ell_{\beta,c'}(F_{\rm top})(\rho.\mathrm{low}\,n\,h(\text{read}_{\beta,c'}\psi))$ in `ClsT.Is.tail`. It is weighted by $\operatorname{volLev}(c.\mathrm{volT},B.U)/|\operatorname{Stab}(B.U,B.h(c'))|$. The class translation of the top row is given by `ClsT.Is.top` and the finite-level invariance by `inv`. The native pin `withTop` sets the translation coefficient to $\epsilon$ at $g.bT$ and $c_P=\epsilon\,\operatorname{volLev}(g.\mathrm{volT},\mathrm{movedLev})$. Thus the weighted lowered sum equals $(t s).c_P(t s).\mathrm{tail}\,n\,h\,\psi\,F_{\rm top}$ by the tail tie, and the integrated `perT` is $a$ times this sum. This proves one scalar for all the tuple, column and row-map variations *at fixed test data*, including zero outcomes. The factor $c_P$ belongs to this seesaw normalization. Inserting a volume or $c_P$ in (3) would require a separate calculation. [Realization and tail ties][clst] · [Choice of scalar and class sum][perscalar] · [Top translation coefficient][withtop] · [PR #27 branching trace](../../literature/S1-S2-weyl-branching.md)

The first comparisons for this route are the printed lowered class read with `read` on each $\beta,c'$ and the printed row coefficient functional with $\ell_{\beta,c'}(F_{\rm top})$ on the same components. The single sum above covers the native $\beta,c'$ blocks. To apply its scalar to the printed forms requires realizing every row and column in (4) through the same fixed $y,v$, or tying the transported scalar for two varying tests $(y_1,v_1),(y_2,v_2)$ whenever both contribute nonzero restrictions. Likewise separate branching normalizations on two nonzero component restrictions require compatibility of their factors or a proof of (4) after summation. The printed text does not index the post-branching evaluation, so one cannot identify two actual discrepant blocks from it. Multiplicity one determines intertwiner ratios on the representation to which it applies. It gives no nonzero witness on $W_u\times R_\mathbb C$ by itself. [Class data][clst] · [Scalar proof][perscalar] · [Long endpoint][longend]

## Independent check via JustRH §14

The printed bilinear form from the Bessel model is $M(x,r)=c_u^{-1/2}\langle j(r),\mathcal P_u i_u(x)\rangle_{\mathcal H}$. The first slot of the Petersson form is conjugate linear and $j$ is conjugate linear. Hence $M(x,br)=c_u^{-1/2}\langle\bar b j(r),\mathcal P_u i_u(x)\rangle=b\,M(x,r)$, and additivity and column linearity give a functional on the tensor product. The positive finite-orbit volume $c_u$ is already included. The first part of the proof of `prop:bessel-rows` assumes Hypothesis 14.2, transfers all relations in $\ker p$ and unfolds to obtain $\ker p\subseteq\ker M$, so $M=\kappa_u p$. That argument uses the complex composite from §7, without using the descent, integrality or height clauses of 13.1. The subsequent slope filtration uses 13.1 and supplies no independent comparison. The transfer proof does not give $\kappa_u\ne0$. For $p\ne0$ that needs $M$ nonzero on the actual tensor product. Injectivity of $j$, the positive orbit volume and a nonzero column in $\mathcal H$ do not ensure a nonzero pairing after row projection. [JustRH §14, Hypothesis 14.2 and Proposition 14.3][bessel]

There is a native result with a nonzero coefficient. From the same `Evidence` used above, `LinkDIV_at` clause 4 gives `BesselId`. The #16 R4 companion `block_bessel_of_retained_evidence` also derives `BlockReal_at` on that family. The definition of `BesselId` gives one row isometry $V$ common to the words and, for each word, a column isometry $U_u$ and $a_u\ne0$ with `Bu` equal to $a_u\,\mathrm{besS}\,u$ in these transformed coordinates. Put
$$
 M^n(x,r)=D.\mathrm{besS}\,u\big(U_u(D.\mathrm{jN}(J_0x)),\,V(D.\mathrm{jEE}(J_Rr))\big)
$$
on basis tensors and extend linearly. `sEE` is conjugate linear in the row, so the two conjugations cancel here too. `BuRational` gives $M^n=a_u^{-1}n$. The archive's `block_eq` displays this inverse and the linear-dual row transpose in matrices. The proof of `blockReal_at_of` subsequently applies identity or conjugation according to the embedding. These native results and $a_u\ne0$ follow from native evidence without the printed 13.1. They allow $n=M^n=0$ on a word. [Native Bessel identity][nativebessel] · [Native Bessel pairing][nativerat] · [Native matrix form][block] · [#16, existing/R4/original.lean, lines 115–145][zip]

The actual bridge would be $M=\beta_u M^n$ with $\beta_u\ne0$ on the same tensors. Sufficient data are an isometry identifying the Petersson forms, identification of $j$ with `sEE` on the transported rows including $V$, identification of $i_u$ with the transported type including $U_u$, and a single nonzero ratio of $\mathcal P_u$ to the native `Pu` on that type after matching their seeds, projectors and translations. The #38 worked example lists comparable identifications as assumptions. Its object substitution does not prove them for the printed seeds. With a linear isometry $\Theta$ from the printed space to the native one, if the transported row is $d$ times the native row and the transported column operator is $f$ times the native column operator, then $\beta_u=c_u^{-1/2}\bar d f$. Thus $M=\gamma_u n$ with $\gamma_u=\beta_u/a_u$, and, for $\kappa_u\ne0$, $p=(\gamma_u/\kappa_u)n$. For $n\ne0$ the bridge with $\beta_u\ne0$ would itself ensure $M\ne0$ and hence $\kappa_u\ne0$. If $M=0$, both $M=\kappa_u p$ and an identity $M=\gamma_u n$ with zero coefficients can hold for unrelated nonzero $p,n$. No source located gives the bridge in the fixed frames or the required printed nonzero evaluation on a selected word. Even a complex bridge would leave the field and ideal tests below. [Issue #38 worked example, DICTIONARY.md][zip38] · [JustRH §14][bessel] · [Native matrix form][block]

Use the embedding convention before taking a ratio. `MiStar2AtRealisation` transports the coefficients by `cj` when changing realization. Linearity in the rows of $M$ does not eliminate conjugation of the scalar *inside* the first Petersson slot. The long normalization remark puts $\rho(t)=c(t)/c(\mu_0)$ on the definite-period side, so $\rho(t)\mathrm{Pt}_t=B$ and $\mathrm{Pt}_t=\zeta(u,t)B$ give $\zeta(u,t)=\rho(t)^{-1}$ after the relevant transport and cancellation on a nonzero pairing. At $\mu_0$ the native convention is one. That is the normalization in (2), and cannot pin $\lambda_u$ without identifying the printed base evaluation. The archive's off-base `zetaOf` allows an algebraic preimage test and a fallback on a zero fiber. Its field, tuple and designated-place constraints do not evaluate the printed/native ratio here. [Issue #1 and normalization note][norm] · [Long normalization remark][longrows] · [Embedding transport][cj] · [Off-base coefficient convention][zeta]

## Conditional descent and finite and archimedean costs

For $n\ne0$ the condition is $\ker n\subseteq\ker p$ on the full tensor product. Indeed choose a rational basis tensor $e_*=x_{i_0}\otimes r_{j_0}$ with $n_*=n(e_*)\ne0$. Every tensor $z$ is the sum of $(n(z)/n_*)e_*$ and an element of $\ker n$. Equivalently, test every rational basis tensor $e_{ij}=x_i\otimes r_j$ using
$$
 p_{ij}n_*-n_{ij}p_*=0,\qquad p_*=p(e_*).
 \tag{5}
$$
This tests a spanning set of $\ker n$ via $e_{ij}-(n_{ij}/n_*)e_*$, including relations across different columns and rows. Since the pure basis tensors span, one symbolic evaluation identity such as (4) suffices for all entries. Neither a per-block factor nor a single pivot determines proportionality. Equation (2) evaluates the native side exactly. Its printed counterparts needed for (5) remain open.

| Case on the actual spaces | Conclusion |
| --- | --- |
| $n=p=0$ | The zero map descends and is integral. The guarded height clause is vacuous and there is no unique ratio. |
| $n=0,\ p\ne0$ | Any basis pair with $p_{ij}\ne0$ is a witness against scalar comparison. Descent of $p$ would then need a different argument. |
| $n\ne0,\ p_*=0$, and (5) holds | All $p_{ij}$ vanish. The printed zero map meets the arithmetic clauses and the unique factor is zero. |
| $n\ne0$ and (5) fails | A nonzero cross difference on the indicated basis pairs witnesses failure of a single scalar. |
| $n\ne0,\ p_*\ne0$, and (5) holds | $\lambda_u=p_*/n_*$ is unique. The map descends in the specified rational frames exactly when $\lambda_u\in\sigma(F^\times)$. |

For the last row, $n_*$ is a nonzero element of $\sigma(F)$ by (2). If $p$ comes from an $F$-bilinear form, then $p_*$ is also in $\sigma(F)$, and their ratio is in $\sigma(F^\times)$. Conversely, $\eta_u=\sigma^{-1}(\lambda_u)$ in $F^\times$ gives the rational form $\eta_u b^n_u$, with all complex values equal to $p$ by (5). Injectivity of $\sigma$ gives uniqueness. This argument needs no prior printed rationality. To determine the principal fractional ideal use $(\eta_u)=\prod_w\mathfrak p_w^{v_w(\eta_u)}$. Writing $\eta_u=a_0/b_0$ with $a_0,b_0\in\mathcal O_F\setminus\{0\}$ covers places outside $(a_0b_0)$. A proof of integrality of both $\eta_u$ and $\eta_u^{-1}$, or equality of the two principal ideals $(a_0)=(b_0)$, proves $(\eta_u)=\mathcal O_F$. An absolute value bound, a norm computation alone, an algebraic preimage over a larger field or an approximate pivot cannot establish the indicated membership and ideal.

**Finite places.** Localize in the transported rational frames with $A=\mathcal O_{F,w}$ and $v_w(\pi)=1$. Keep #44's notation $N^p_w=\pi^{-a}\Lambda^p$, $N^n_w=\pi^{-b}\Lambda^n$, with $a=\lfloor e_w z_{uw}\rfloor$, $b=\lfloor e_w L.\mathrm{sg}(u,w)\rfloor$. For $x\in\Lambda^p$ and $r\in R^p_w$, suppose $\pi^s\Lambda^p\subseteq\Lambda^n$ and $\pi^tR^p_w\subseteq R^n_w$. Native integrality gives $b^n_u(\pi^{s-b}x,\pi^t r)\in A$. So
$$
 (\eta_u b^n_u)(\pi^{-a}x,r)
 =\eta_u\pi^{b-a-s-t} b^n_u(\pi^{s-b}x,\pi^t r)
 \in A \quad\text{if}\quad a+s+t\le b+v_w(\eta_u).
 \tag{6}
$$
All finite tests give global integrality in the dual by localization. Full finite lattices agree outside finitely many places for a fixed point and word after clearing denominators of generators in both directions. The relevant places also include the exponent supports and the support of $(\eta_u)$. The proof uses a sufficient certificate. Extra divisibility of the native image can improve it. In the unit case (6) is exactly the #44 test. #44 supplies the ordinary-place ordering only after matching the Minkowski argument, with lattice inclusions still required. #45 supplies the conditional inactive-half source inclusion at $T_u$ under the saturated-base inclusion. On the active half the Hecke product, orientation and membership comparison still enter $s$. Both halves need the projected rows for $t$. The retained inert comparisons, other exceptional places and the two separate §10 endpoint bounds retain their own hypotheses. [Finite transport and #44](README.md#finite-place-transport) · [#45 auxiliary tests](auxiliary_hecke_lattices.md) · [I2–I3](unresolved_interfaces.md#i2--source-and-exponents)

**Metrics and §15.** For a nonzero descended map, at fixed metrics the squared operator norm at $\tau$ is multiplied by $|\tau(\eta_u)|^2$. Thus the exact height increment is
$$
 h_{\mathrm{scal},u}=\frac{1}{[F:\mathbb Q]}\sum_\tau 2\log|\tau(\eta_u)|
                    =\frac{2}{[F:\mathbb Q]}\log|N_{F/\mathbb Q}(\eta_u)|.
 \tag{7}
$$
Both embeddings of each complex place occur in the sum. In the native metric the archive averages squared-norm logs over infinite places. For its totally complex field the conjugate-frame extension gives the same norm on both embeddings, and `meanEmb_eq_meanLog` reconciles the two averages. Compare printed source and row Gram matrices at every embedding, including the $\kappa_\tau\prod_j\lambda_{jz\tau}$ factors on the nonzero row types and the inverses of those factors on the linear dual. In the ledger, if $c_{u,\tau}>0$ bounds the printed-to-native norm ratio for the native form, use $\delta_u=2\mathbb E_\tau\log c_{u,\tau}$. The scalar commutes with the metric comparison, and the guarded native height gives the sufficient bound
$$
 U'_u=D.\mathrm{div}.h(u)+\delta_u+h_{\mathrm{scal},u}\le h_u .
$$
A unit cancels its own contribution in (7). With the target lattice fixed and only a common row squared-norm rescaling, the dual height shift also cancels the opposite shift in $\mu(C)$ in the accounting expression. That metric cancellation is independent of (7). If some word is nonzero, $M=\max_{u:p_u\ne0}(U'_u+A\log T_u)$ is the least common offset that certifies the guarded height bounds from these envelopes. The inequality $\mu(C)+M-\mathcal L-H_\Omega\le e_4$ establishes the existence of an offset within the accounting allowance, with $h_u=M-A\log T_u$. To certify the bounds for §15's prescribed $h_u=H_{15}-A\log T_u$, check $M\le H_{15}$, where $H_{15}=\max_v(t_v+A\log T_v)$ ranges over all words. The prescribed offset also needs to meet the accounting inequality at $H_{15}$, as in the proof of `thm:height-account` under `hyp:height-norms`. If all words are zero, the height guard imposes no lower bound on the common offset. The scalar computation supplies neither the comparison cost nor the required budget inequality. [Normalization ledger](normalization_ledger.md#one-sided-comparison-and-the-uniform-budget) · [Hypothesis 13.1][period] · [JustRH §15 budget][height] · [I4–I5](unresolved_interfaces.md#i4i5--metrics-and-height)

Relative to #16 entry 13 and #44 I1, exact equality is the case $\eta_u=1$. The argument above permits any certified unit and computes the required changes for a certified nonunit. Relative to #45, the only change in the local certificate is the scalar valuation in (6). None of these implications provides family evidence for the missing equality (4).

## Synthetic controls and replay

| Synthetic fixture | Exact result |
| --- | --- |
| $n=I_2,\ p=\operatorname{diag}(1,-1)$ | Unit factors $1,-1$ on the two nonzero blocks. The last diagonal entry gives cross difference $-2$ with the first as pivot. |
| Terminal functions $(1,0),(1,1)$, image $\langle e_1\rangle$ | Equal on the image. Evaluation on $e_2$ differs by $1$ in the ambient space. |
| $n=(1,0),p=(1,1)$ and zero variants | A matching pivot leaves cross difference $1$. Both zero, native zero only, and printed zero only give the three zero verdicts without dividing by zero. |
| $F=\mathbb Q,\ n=(1,2),\ p=\sqrt2(1,2)$ | (5) holds in $\mathbb Q[T]/(T^2-2)$. The pivot ratio is the class of $T$, outside $\mathbb Q$ by Eisenstein at $2$. |
| $\eta=1+\sqrt2$ | Norm $-1$ and inverse $\sqrt2-1$. The two squared factors are $3+2\sqrt2$ and $3-2\sqrt2$, with product $1$ and cancelling logarithms. |
| $\eta=(2+i)/(2-i)$ in $\mathbb Q(i)$ | Both Gaussian generators are prime by norm $5$ in $\mathbb Z[i]$, and they are nonassociates since their quotient $(3+4i)/5$ is outside $\mathbb Z[i]$. Thus the ideal is $(2+i)(2-i)^{-1}$, with valuations $+1,-1$ and zero elsewhere. Norm $1$ gives height increment zero, and the standard rank-one scalar map fails integrality at $(2-i)$. |
| At $3$, $\eta=1/3$, $a=b=t=0$ | Standard source lattices give $s=0$ and value $1/3$ on the generators. Taking printed source $3\mathbb Z_{(3)}$ gives least shift $s=-1$ and value $1$, with the native identity map and standard rows in both cases. |

Reproduce from the worktree root with the following commands. The first two outputs are compared byte for byte with the already tracked receipts. The new script reuses the rank-one model and exact valuation from `check.py`. Its [receipt](negative_controls/descent_result.txt) concerns the synthetic data above. No synthetic fixture is a test of (4) on a selected word.

~~~sh
python3 -B audit/period_map_correspondence/negative_controls/check.py
python3 -B audit/period_map_correspondence/negative_controls/aux_hecke_check.py
python3 -B audit/period_map_correspondence/negative_controls/descent_check.py
git diff --check
git status --short
git diff --cached --check
~~~

Evidence checked includes #16's `NativeComposite.lean`, `family-sources/OpusHeavy/FamilyDictionaryJoin.lean` and `existing/R4/original.lean`, their source and saved check records, and #38's row 05 and Bessel worked example. The #16 ZIP SHA-256 is `bc9f049eea7891aec1b506c44def04bc2dcb6f855d606d0037d3afc3e9af4dbf`. The #38 ZIP SHA-256 is `1013245a21655d4d664a1255676919dae0c1bd4f47b61a160b1b62f8dd3e3347`. This is a paper audit and source read. The Lean pin uses Lean `v4.33.1` with the community cache at `dfb571ff830b527224f1af09b00c7cccfc3b7ab3` and Mathlib `0df444a360eaa60ab8c11dca51a86af692955474` in the source-trace configuration. No Lean compilation or kernel replay was run for this contribution. #16's supplied replay uses cached archive imports and checks companion declarations. Its family-join wrapper is `bash reproduce-family.sh /absolute/path/to/rh-original-cache` from the extracted attachment after its cache preparation. [#16 receipts and replay instructions][zip] · [Source-trace reproducibility](../source_trace_window/REPRODUCE.md)

[pr44]: https://github.com/jimjamzola/RH-Alpoge-Reconstruction/pull/44
[pr45]: https://github.com/jimjamzola/RH-Alpoge-Reconstruction/pull/45
[pr27]: https://github.com/jimjamzola/RH-Alpoge-Reconstruction/pull/27
[i1]: https://github.com/jimjamzola/RH-Alpoge-Reconstruction/issues/1
[i16]: https://github.com/jimjamzola/RH-Alpoge-Reconstruction/issues/16
[i38]: https://github.com/jimjamzola/RH-Alpoge-Reconstruction/issues/38
[zip]: https://github.com/user-attachments/files/35918169/BK-NU-CC-issue16.zip
[zip38]: https://github.com/user-attachments/files/35897980/3-JustRH-package.zip
[spacing]: ../../JustRH/sec7_theta_chain.tex#L17-L39
[chain]: ../../JustRH/sec7_theta_chain.tex#L127-L205
[period]: ../../JustRH/sec13_period_slopes.tex#L16-L47
[bessel]: ../../JustRH/sec14_bessel_periods.tex#L66-L117
[height]: ../../JustRH/sec15_heights.tex#L37-L133
[longchain]: ../../manuscript/sec15_heights.tex#L146-L152
[longend]: ../../manuscript/sec15_heights.tex#L752-L805
[longrows]: ../../manuscript/sec14_bessel.tex#L327-L487
[norm]: ../../review/issue1-period-normalization.md#L34-L79
[nativebasis]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/LocalRingCardinality/RhoDetPrimeEqMuTildeMulChiPow.lean#L185-L191
[nativerat]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/LocalRingCardinality/RhoDetPrimeEqMuTildeMulChiPow.lean#L353-L365
[section]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/LocalRingCardinality/DataBu.lean#L8-L39
[kernel]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/LocalRingCardinality/DataKernels.lean#L55-L195
[nativebuilt]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Development/AbelianVarietyTheory/Definitions/AutomorphicMembership/LatAtLattice.lean#L94-L193
[nativeend]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Development/AbelianVarietyTheory/Definitions/AutomorphicMembership/PredMemGamRanks.lean#L504-L554
[br]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/LocalToGlobal/Columns/FiniteSumNonzeroLargeDepth.lean#L106-L137
[fock]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/LocalToGlobal/Columns/CoefModB.lean#L16-L68
[pc]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/SharpRestriction/Divisibility/StatementFT/PeriodPointConditions.lean#L12-L35
[pcaudit]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Development/AbelianVarietyTheory/Proofs/GlobalInterpolation/VAddNonnegOfInt.lean#L28-L76
[tailco]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Development/AutomorphicArithmetic/ThetaCorrespondence/ThetaPairLifts/ThirdPlaceSeries/TopReadAt.lean#L40-L70
[clsproducer]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Development/AutomorphicArithmetic/ThetaCorrespondence/ThetaPairLifts/ThirdPlaceSeries/ClsPinDOfFamCol.lean#L22-L92
[clst]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Development/AbelianVarietyTheory/Definitions/LatticeFrames/OnFramesRdApply.lean#L127-L153
[perscalar]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Development/AbelianVarietyTheory/Proofs/DecoratedLatticeProofs/SeeSawLastPeriodFactorizationOfClassData.lean#L72-L144
[withtop]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Development/AbelianVarietyTheory/Definitions/LatticeFrames/PinColTOfPinColL.lean#L94-L104
[nativebessel]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/SharpRestriction/GlobalTheoremInputs.lean#L65-L83
[block]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/SharpRestriction/GlobalSchurBounds/TopDensityNGeSixteen.lean#L1245-L1311
[cj]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Development/AutomorphicArithmetic/ThetaCorrespondence/ThetaPairLifts/ThirdPlaceSeries/MiStar2AtRealisation.lean#L126-L147
[zeta]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/LocalToGlobal/IndefiniteReal/IsometricPeriodsOfHypotheses.lean#L118-L119

**Question for the manuscript authors.** Is the $P_u$ of JustRH §7 the §14 `tail` of the long manuscript on the prescribed word-chain image and the same projected base rows at $\mu_0$, and which class weights and Haar volume normalization enter that evaluation? [JustRH §7][chain] · [Long §14, (D2) and base rows][longrows] · [#16 native composite][zip]

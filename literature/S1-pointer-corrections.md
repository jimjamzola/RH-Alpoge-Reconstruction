# Citation and pointer corrections for S1 rows

This note records corrected citations and page-level pointers for S1 rows of the ledger. It changes no status.

The pointers come from the AI page reads reported in [issue #41](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/issues/41). Every theorem number, page number and statement given below was read again from the printed page (a page image, or the text layer of the same file) when this note was written. No person has checked them. The comparisons between the printed statements and the archive's statements are not made here. They are listed for each row as open.

## `PUB:BesselUniquenessReal`

The row cited Jiang, Sun and Zhu in Ann. of Math. 172 (2010). The paper is D. Jiang, B. Sun and C.-B. Zhu, *Uniqueness of Bessel models: the archimedean case*, Geom. Funct. Anal. 20 (2010) 690–709 ([journal](https://doi.org/10.1007/s00039-010-0077-4), [arXiv:0908.1728](https://arxiv.org/abs/0908.1728), whose pagination differs). Row `PCVB-C-16#2` already cites it this way.

- **Theorem A, p. 690.** Let $G$ be one of $`\mathrm{GL}_n(\mathbb R)`$, $`\mathrm{GL}_n(\mathbb C)`$, $`\mathrm U(p,q)`$, $`\mathrm O(p,q)`$, $`\mathrm O_n(\mathbb C)`$, let $`r\ge0`$ with $`n\ge2r+1`$, $`p\ge r`$, $`q\ge r+1`$, let $`S_r=N_{S_r}\rtimes G_0`$ be the $r$-th Bessel subgroup and $`\chi_{S_r}`$ a generic character of $`S_r`$. For irreducible representations $\pi$ of $G$ and $`\pi_0`$ of $`G_0`$, both in the class $\mathcal{FH}$, the space $`\operatorname{Hom}_{S_r}(\pi\widehat\otimes\pi_0,\chi_{S_r})`$ has dimension at most one.
- **The class $\mathcal{FH}$** (Fréchet, smooth, of moderate growth, admissible and $Z(\mathfrak g_{\mathbb C})$-finite) is recalled on p. 691. **Bessel subgroups:** §2.1, p. 692. **Generic characters:** §2.2, p. 693.

The row's second source is B. Sun and C.-B. Zhu, *Multiplicity one theorems: the Archimedean case*, Ann. of Math. 175 (2012) 23–44 ([journal](https://doi.org/10.4007/annals.2012.175.1.2)).

- **Theorem B, p. 24.** For $G$ one of the classical groups listed there and $G'$ the standard subgroup, with $V$ and $V'$ irreducible Casselman–Wallach representations of $G$ and $G'$, the space of $G'$-invariant continuous bilinear functionals on $V\times V'$ is at most one-dimensional.
- Jiang–Sun–Zhu, p. 691, say that for $r=0$ their Theorem A is this theorem. So the row's two sources are one theorem and its case $r=0$.

**Comparisons left open in this row.** The archive statement ([`BesselUniquenessReal`][bessel]) is about an irreducible unitary representation $\sigma$ of $\mathrm U(J)$, forms on its smooth vectors, and a finite-dimensional irreducible $\pi_0$. The source is about representations in the class $\mathcal{FH}$. Matching the two needs the comparison of these classes of representations, the identification of the archive's frame data with the Bessel subgroup and its generic character, and the sign of the hermitian form. None of these is settled by this note.

**Statuses to reconcile.** The Bessel bundle and its parts currently disagree:

| Row | Audit | Status | Source cell |
|---|---|---|---|
| `PCVB-C-16` | S1+S2 | `SOURCE_NOT_LOCATED` | see member PUB rows |
| `PCVB-C-16#1` | S1 | `SOURCE_NOT_LOCATED` | see member PUB rows |
| `PCVB-C-16#2` | S2 | `VERIFIED_DERIVED` | Jiang–Sun–Zhu, GAFA 20, Theorem A |
| `PUB:BesselUniquenessReal` | S1 | `SOURCE_NOT_LOCATED` | Jiang–Sun–Zhu; Sun–Zhu |

Section 2.8 of the [S2 verification report](audits/S2_Verification_Report.md) gives the comparison behind `PCVB-C-16#2`: it matches `IsFrame` with the $r$-th Bessel subgroup and uses three bridges (smooth vectors of an irreducible unitary representation lie in $\mathcal{FH}$; the finite-dimensional $\pi_0$ lies in $\mathcal{FH}$; $J\mapsto-J$ for the sign of the form). It records that the genericity definitions were matched at the level of the summary, with medium confidence. So all four rows point to the same theorem, and they differ in whether the comparison has been made: S2 made it with the bridges above, and the S1 rows had not opened the source. This note leaves all four statuses as they are.

## `PUB:DiscreteSeriesUpqUnique`

The source is Harish-Chandra, *Discrete series for semisimple Lie groups. II. Explicit determination of the characters*, Acta Math. 116 (1966) 1–111 ([open access, p. 96](https://projecteuclid.org/journals/acta-mathematica/volume-116/issue-none/Discrete-series-for-semisimple-Lie-groups-II--Explicit-determination/10.1007/BF02392813.pdf#page=96); the PDF page number equals the printed page number).

- **Theorem 16, §41, p. 96.** For any $\lambda\in L'$ there is a unique $\omega(\lambda)\in\mathcal E_d$ with $\Theta_{\omega(\lambda)}=(-1)^q\varepsilon(\lambda)\Theta_\lambda$. The map $\lambda\mapsto\omega(\lambda)$ of $L'$ into $\mathcal E_d$ is surjective, the formal degree is $d(\omega(\lambda))=c^{-1}[W_G]\,|\varpi(\lambda)|$, and $\omega(\lambda_1)=\omega(\lambda_2)$ if and only if $\lambda_1$ and $\lambda_2$ are conjugate under $W_G$.
- **Theorem 15, p. 94**, fixes the notation that Theorem 16 uses: for fixed $\lambda\in L'$ the characters $\Theta_\omega$, $\omega\in\mathcal E_d(\lambda)$, form a base of the space of tempered invariant distributions $\Theta$ with $z\Theta=\chi_\lambda(z)\Theta$, and the number of discrete classes with infinitesimal character $\chi_\lambda$ is $[\mathcal E_d(\lambda)]=[W(\lambda)][W_G]^{-1}$. The constant $c$ is defined on the same page. The discrete series $\mathcal E_d$ and the formal degree are defined in §37, p. 88.

The archive's condition `IsDS ε lam` identifies the representation by a $K$-type of highest weight $\lambda+\rho_n-\rho_c$ (see the row's normalization notes), not by its character. The printed characterization of $\pi_\lambda$ by its $K$-types is W. Schmid, *Some properties of square-integrable representations of semisimple Lie groups*, Ann. of Math. 102 (1975) 535–564 ([JSTOR](https://www.jstor.org/stable/1971043)).

- **Theorem (1.3), pp. 536–537.** Up to infinitesimal equivalence, $\pi_\lambda$ is the one and only irreducible representation of $G$ whose restriction to $K$ contains the irreducible $K$-module of highest weight $\lambda-\rho_c+\rho_n$ and contains no irreducible $K$-module with a highest weight of the form $\lambda-\rho_c+\rho_n-A$, with $A$ a non-empty sum of roots in $\Psi$.

**Comparisons left open in this row.** The archive statement ([`DiscreteSeriesUpqUnique`][upq]) says that two representations satisfying `IsDS ε lam` are unitarily equivalent. Matching it with the printed theorems needs the passage from `IsDS` to Harish-Chandra's parameter $\lambda$ (or to Schmid's two conditions), and from the semisimple groups of the sources to $\mathrm U(p,q)$. The row's normalization notes on the parameter, the lowest $K$-type and the Haar measure are unchanged.

## `PUB:DiscreteSeriesHermitianUnique`

The row cited "Harish-Chandra 1966 + transport between forms" with no location. Its published input is the same Theorem 16, p. 96. No separate printed statement for a general hermitian form was located.

**The dependence on the previous row is exact in the archive.** The statement ([`DiscreteSeriesHermitianUnique`][herm]) concerns a hermitian matrix $J$ written as $P^{\ast}J_\varepsilon P=P'^{\ast}J_\varepsilon P'$ with two invertible matrices, and two representations $\sigma$, $\sigma'$ of $\mathrm U(J_\varepsilon)$ satisfying `IsDS ε lam`. It asserts a unitary $U$ with $U\,\sigma'(P'gP'^{-1})=\sigma(PgP^{-1})\,U$ for all $g\in\mathrm U(J)$. The archive proves

`discreteSeriesHermitianUnique_iff : DiscreteSeriesHermitianUnique ↔ DiscreteSeriesUpqUnique`

at [line 59 of the same file][iff]. So this row needs no published theorem beyond the one for `PUB:DiscreteSeriesUpqUnique`, and it can follow that row once that comparison is settled.

**The transport between forms, written out.** By the ground rule of the S1 report a Lean proof does not discharge a citation, and the report names the archive's proofs as the place to extract a written proof. The following is the archive's argument in words. It was written by a model from the Lean proof and has not been reviewed by a person.

*Claim.* `DiscreteSeriesUpqUnique` implies `DiscreteSeriesHermitianUnique`. The converse is the case $J=J_\varepsilon$, $P=P'=1$.

*Proof.* Write $\mathrm U(J)=\{g: g^{\ast}Jg=J\}$.

1. If $g\in\mathrm U(J)$ then $PgP^{-1}\in\mathrm U(J_\varepsilon)$, because $(PgP^{-1})^{\ast}J_\varepsilon(PgP^{-1})=P^{-\ast}g^{\ast}(P^{\ast}J_\varepsilon P)gP^{-1}=P^{-\ast}g^{\ast}JgP^{-1}=P^{-\ast}JP^{-1}=J_\varepsilon$. The same holds for $P'$.
2. Put $k=PP'^{-1}$. Then $k\in\mathrm U(J_\varepsilon)$, because $k^{\ast}J_\varepsilon k=P'^{-\ast}(P^{\ast}J_\varepsilon P)P'^{-1}=P'^{-\ast}JP'^{-1}=J_\varepsilon$. Also $k\,(P'gP'^{-1})=PgP'^{-1}=(PgP^{-1})\,k$. (In the archive, `frame_mem`, line 28, and the identity `k3`.)
3. By `DiscreteSeriesUpqUnique` there is a unitary $U_0$ from the space of $\sigma'$ to the space of $\sigma$ with $U_0\,\sigma'(h)=\sigma(h)\,U_0$ for all $h\in\mathrm U(J_\varepsilon)$.
4. `IsDS` includes that $\sigma$ is multiplicative on $\mathrm U(J_\varepsilon)$, with $\sigma(1)=1$, and acts by isometries. So $\sigma(k)$ is a unitary operator, with inverse $\sigma(k^{-1})$.
5. Put $U=\sigma(k)\,U_0$. For $g\in\mathrm U(J)$, using steps 1 to 4,
   $U\,\sigma'(P'gP'^{-1})=\sigma(k)\,\sigma(P'gP'^{-1})\,U_0=\sigma(k\,P'gP'^{-1})\,U_0=\sigma(PgP^{-1}\,k)\,U_0=\sigma(PgP^{-1})\,U.$ ∎

The row's source cell still reads "transport between forms" and is left as it is.

## Remaining PCVB-C-11 pointers

The attribution to [issue #41](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/issues/41) above applies to the two original entries. The pointers for these 19 rows come from a separate AI-assisted reading of the printed sources. Danny has not verified the mathematics. All comparisons below remain open.

### Automorphic forms

Harish-Chandra, *Automorphic Forms on Semisimple Lie Groups*, Lecture Notes in Mathematics 62 (1968), ch. I.

- **§1, pp. 1–2, and §2, pp. 6–7.** Assume the reductive $\mathbb Q$-group satisfies (1) and (2′). Condition (1) requires $\chi^2=1$ for characters defined over $\mathbb Q$ ($\chi\in X_{\mathbb Q}(G)$). Under (2′) the centralizer of each maximal torus meets every connected component. Fix arithmetic $\Gamma$, a finite-dimensional representation $(\sigma,V)$ of $K$ and a commuting action $\chi$ of the centre of the enveloping algebra on the same space. Take continuous $V$-valued functions on $G/\Gamma$ of polynomial growth satisfying $f(kx)=\sigma(k)f(x)$ and, distributionally, $zf=f\chi(z)$.
- **Theorem 1, p. 8.** The space of these automorphic forms for fixed $(\sigma,\chi)$ is finite-dimensional. Replacing $\chi$ by annihilation by an ideal of finite codimension requires an argument.

**Comparisons left open**

- `PUB:HarishChandraFinite` — For the chosen frames and fixed open level, identify the arithmetic quotients, check growth, and assemble the finite set of compact types. Match the scalar centre and the prescribed operators with $\chi$ on passage to the derived group.
- `PUB:AutomorphicFormsFiniteGL` — For $\mathrm{GL}_a$ over the totally complex field, separate the split scalar action before restriction to the derived group. At fixed finite level identify the arithmetic subgroups, verify growth and recover the finite set of compact types and the central action from the coefficient span and eigenvalues.
- `PUB:AutomorphicFormsFiniteUnitary` — For `AutFinite`, identify the unitary arithmetic subgroups at fixed finite level, check growth and sum over the specified finite set of compact types. Track the scalar centre through restriction to the special unitary group and compare the resulting action with $\chi$.

### Discrete series

- **Acceptability.** Harish-Chandra, *Discrete Series I*, Acta Math. 113 (1965), §19, p. 288, assumes it. Page 306 refers to [2(m), §18] for an acceptable complexification (bibliography, p. 318). The definition is in *Invariant eigendistributions on a semisimple Lie group*, Trans. Amer. Math. Soc. 119 (1965), §18, pp. 483–484. For a Cartan subgroup $A$ of a connected reductive $G$ and some complexification $j:G\to G_{\mathbb C}$, the half-sum $\rho$ of the positive roots must exponentiate to a complex analytic character on the corresponding complex Cartan $A_{\mathbb C}$, giving $\xi_\rho$ on $A$ by pullback. This condition is independent of the positive system and Cartan choice.
- **Harish-Chandra, Acta Math. 116 (1966), §39 and §40, p. 90, and Theorems 15–16, pp. 94, 96.** The author assumes acceptability from §39 and $\operatorname{rank}G=\operatorname{rank}K$ from §40. For $\lambda\in L'$, Theorem 15 gives the character basis and its dimension described above. Theorem 16 gives the signed character, the classes up to $W_G$ and the degree $c^{-1}|W_G|\,|\varpi(\lambda)|$, with $c$ fixed on p. 94.
- **Schmid, Ann. of Math. 102 (1975), pp. 535–537, Theorem (1.3).** In the linear connected semisimple equal-rank setting, take a nonsingular shifted parameter and put $\Psi=\{\alpha:(\alpha,\lambda)>0\}$ as in (1.1), p. 536. Among irreducible quasi-simple representations, occurrence of $\mu=\lambda+\rho_n-\rho_c$ and exclusion of $\mu-A$ for every nonempty sum $A$ of roots in $\Psi$ characterize the representation up to infinitesimal equivalence. **Corollary (4.19), p. 560** extends **Lemma (4.13), p. 557** to every nonsingular parameter. The $K$-finite module is the unique irreducible quotient of the module constructed from $\Psi$ and $\lambda$ in the lemma.
- **Atiyah–Schmid, Invent. Math. 42 (1977), pp. 5, 14, 41–42.** Take a connected real semisimple group with finite centre and compact Cartan $H$. **(3.15), p. 14** sets $\operatorname{vol}K=\operatorname{vol}(M/K_1)=1$. For nonsingular $\lambda\in\Lambda_\rho$, **Theorem (8.1), p. 41** gives the character on regular points of $H$ and the formal degree. Take $\Psi=\{\alpha:(\alpha,\lambda)>0\}$, $\rho$ its half-sum and $q=\frac12\dim(G/K)$. In their notation these are

$$
\Theta_\lambda =
(-1)^q\frac{\sum_{w\in W}\varepsilon(w)e^{w\lambda}}
{\prod_{\alpha\in\Psi}(e^{\alpha/2}-e^{-\alpha/2})},
\qquad
d(\lambda-\rho)=\prod_{\alpha\in\Psi}\frac{(\alpha,\lambda)}{(\alpha,\rho)}.
$$

Here $\Lambda_\rho$ is the character lattice shifted by the half-sum of positive roots. The invariant eigendistribution with this restriction and bounded at infinity is unique. All discrete series characters occur. **(8.2), p. 41** identifies parameters modulo the Weyl group of $H$ in $G$. **Theorem (8.5), p. 42** gives the $K$-types. The type of weight $\mu$ occurs once and every other highest weight is $\mu$ plus a sum of roots in $\Psi$.

**Comparisons left open**

- `PUB:DiscreteSeriesClassification` — Verify acceptability and equal rank for the group used in applying the 1966 results. Match the cover, shift $\lambda_a-(n-1)/2\in\mathbb Z$, regular chamber, compact Weyl orbits and signature reordering with the archive family and its infinitesimal characters. Track the central character from $\mathrm{SU}$ to $\mathrm U$ and transport the compact types when diagonalizing a form.
- `PUB:DiscreteSeriesUpqExists` — Check the cover, integrality shift, compact-root chamber and central character needed to extend from $\mathrm{SU}(p,q)$ to $\mathrm U(p,q)$. Derive the archive's minimum of the shifted squared norm from the type inequalities for this parameter.
- `PUB:DiscreteSeriesCoverExists` — The target ([S1 report, lines 792–804](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/blob/4996191fc9c2e2e988efa2bd8fb6de4dca58b3eb/literature/audits/S1_Verification_Report.md#L792-L804)) separates four requirements.
  - `GrpData` ([`DataTheta.lean:93–116`](https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/LocalRingCardinality/DataTheta.lean#L93-L116)) specifies the determinant square-root cover. Identify each element with a pair $(g,w)$ over $\mathrm U(p,q)$ with $w^2=\det g$, respecting the topology.
  - `IsParam` ([`DataTheta.lean:382–385`](https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/LocalRingCardinality/DataTheta.lean#L382-L385)) requires injectivity, strict compact-chamber inequalities, half-integral coordinates and integral differences.
  - `DSRep` ([`DataTheta.lean:165–178`](https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/LocalRingCardinality/DataTheta.lean#L165-L178)) requires a nonzero irreducible unitary representation with positive formal degree $d$. For the given Haar measure the squared coefficient modulus must be integrable for every pair $x,y$, with integral $\|x\|^2\|y\|^2/d$. The module must embed onto the $K$-finite vectors compatibly with differentiation.
  - `HasParam` ([`DefsReal.lean:62–65`](https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/LocalToGlobal/BesselHermitianTheta/DefsReal.lean#L62-L65)) asks only that the Blattner highest weight occur and minimize the squared Vogan norm among the highest weights.

  The construction of the cover representation must separately specify the central character on passing from $\mathrm{SU}$ to $\mathrm U$ and justify any descent through a kernel.

- `PUB:HolomorphicDiscreteSeries` — The comparison with the extreme-vector construction is detailed below.
- `PUB:FormalDegreeCompactDual` ([S1 report, lines 568–583](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/blob/4996191fc9c2e2e988efa2bd8fb6de4dca58b3eb/literature/audits/S1_Verification_Report.md#L568-L583)) — Compare the compact-dual volumes, the product $\prod_{a<b}\frac{|\lambda_a-\lambda_b|}{b-a}$ and the central quotient with the reindexing of `CDHaar` as `sc` times `muG`. Identify this degree with $\|w\|^4/\int_G|\langle w,\pi(g)w\rangle|^2\,dg$ for nonzero $w$ and that same measure. Multiplication of Haar measure by a positive factor divides the degree by that factor.
- `PUB:DiscreteSeriesCharacter` ([S1 report, lines 1872–1877](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/blob/4996191fc9c2e2e988efa2bd8fb6de4dca58b3eb/literature/audits/S1_Verification_Report.md#L1872-L1877)) — Identify the representation from its $K$-types, then match the alternating numerator, positive system, sign, denominator and central lift on the regular compact torus of $\mathrm U(p,q)$. Exhibit an `IsGlobalChar` representative equal to `dsChar` at every regular torus point.

#### Holomorphic discrete series

Harish-Chandra constructs these representations in a highest-weight convention in *Representations of semisimple Lie groups* IV–VI. The case of a simple group with first Betti number one motivates IV (Amer. J. Math. 77 (1955), pp. 743–744). The introduction leaves square integrability to later work.

- **IV, §3, pp. 750–752 and §6, pp. 763, 765.** With a Cartan subalgebra in the compact Lie algebra, take a cyclic weight vector killed by the positive root spaces and with finite-dimensional span under the compact Lie algebra's enveloping algebra. For each positive root $\beta$ outside the totally positive set, Theorem 1 identifies $\Lambda(H_\beta)$ with the last nonzero lowering exponent on the extreme vector. In particular it is a nonnegative integer. Theorem 2 proves the converse construction and uniqueness up to equivalence for the irreducible module.
- **IV, §§7–8, pp. 770–771.** Theorem 3 states infinitesimal unitarity and defers its proof. It requires nonnegative integral values on positive compact roots, zero on positive noncompact roots that are not totally positive, and real $(\Lambda+\rho)(H_\gamma)\leq 0$ for totally positive $\gamma$. Under the integrality hypothesis of Theorem 2, Theorem 4 proves existence of an irreducible quasi-simple Hilbert representation of the simply connected group realizing the module on its finite vectors. This assertion alone gives no unitarity conclusion.
- **IV, §9, Theorem 5, p. 772, Lemma 21, p. 775 and corollary, p. 776.** In the setting of Theorem 3, Theorem 5 gives the maximal left ideal used in the construction. Lemma 21 proves that multiplication identifies $U(\mathfrak p_-)\otimes X^*$ with the module, where $X^*$ is the compact module of the extreme vector and $\mathfrak p_-$ uses the negatives of the totally positive roots. The proof uses $[\mathfrak p_+,\mathfrak k]\subseteq\mathfrak p_+$ and the inclusion of $\mathfrak p_+$ in the annihilating ideal of that vector. Commuting through the compact action then gives annihilation of $X^*$ in this model. The corollary counts weights obtained from weights of $X^*$ by subtracting sums of totally positive roots. It does not single out the $K$-highest weights.
- **V, Amer. J. Math. 78 (1956), pp. 1, 5, 29–32.** The Cartan has compact adjoint image and $G$ is the simply connected cover of $G_0$. Take a real weight satisfying the integrality condition of Theorem 2 in IV. Theorem 2 in V (p. 29) uses equivariant holomorphic functions with finite weighted norm on $G_0$. The positive measurable weight $\mu$ has locally bounded right-translation ratios, uniformly in the base point. When the space is nonzero, the action on a closed cyclic subspace gives an irreducible quasi-simple representation infinitesimally equivalent to the module of IV. For $\mu=1$ the corollary on p. 30 gives unitarity on the whole nonzero space. Theorem 3, pp. 30–32, proves a weaker sufficient condition for infinitesimal unitarity. With the other allowed simple-root coordinates fixed, those for the totally positive simple roots must lie below a common bound or equal it.
- **VI, Amer. J. Math. 78 (1956), pp. 581, 604, 609–610, 612.** Part II assumes every noncompact positive root is totally positive. For real $\Lambda$ with nonnegative integral compact-positive coordinates, the range in Lemma 27 requires $(\Lambda+\rho)(H_\gamma)<0$ for every totally positive $\gamma$. Lemma 29 gives the square-integral criterion for $\psi_\Lambda$ on $G_0$. Section 10 (p. 612) uses the first condition of Lemma 30 and identifies this range with nonvanishing for $\mu=1$. The resulting representation is irreducible, unitary and square-integrable modulo the kernel of $G\to G_0$. Harish-Chandra says that these results together with Lemma 19 of IV (p. 769) give Theorem 3 of IV. IV, Corollary 2 to Lemma 18, p. 769, gives closedness of the infinitesimally unitary parameter set. The limiting argument at equality remains to be checked separately from square integrability.

**Comparisons left open** ([`HolomorphicDiscreteSeries.lean:13–46`](https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Development/AbelianVarietyTheory/PublishedTheorems/TwistedTraceFormula/HolomorphicDiscreteSeries.lean#L13-L46)). Identify the representation for each archive parameter, including the central action, complex structure and chamber. In archive coordinates `pPlus` has true rows and false columns. The opposite block is `pMinus`. Check that the annihilating subalgebra $\mathfrak p_+$ in IV corresponds to `pMinus`, that the generating subalgebra $\mathfrak p_-$ corresponds to `pPlus` and that $X^*$ gives the entire `lowKSub`. Prove annihilation on this whole subspace and equality of the span of iterated `pPlus` actions with all $K$-finite vectors. Schmid (1.3) supplies the exclusion to compare. The archive also requires every $K$-highest weight to be `lowK` plus a sum of roots $e_a-e_b$ with nonnegative integer coefficients, using only $\varepsilon(a)=\mathrm{true}$ and $\varepsilon(b)=\mathrm{false}$. Account for smoothness using the analytic-vector results below.

### `PUB:SchurOrthogonalitySquareIntegrable`

#### On the group itself

**Dixmier, *Les C\*-algèbres et leurs représentations* (1964), §14.** Take a locally compact unimodular group $G$ and a strongly continuous irreducible unitary representation $\sigma$. The coefficients $\varphi_{\xi,\eta}(s)=(\sigma(s)\xi\mid\eta)$ are continuous (13.1.1, p. 249, PDF 263).

- **14.1.1–14.1.3, p. 276 (PDF 290).** The lemmas relate continuous square-integrable functions of positive type to occurrence in the left regular representation. Definition 14.1.3 starts with $\varphi_{\xi,\xi}\in L^2(G)$ for a single nonzero $\xi$.
- **14.2.1–14.2.5, pp. 277–278 (PDF 291–292).** The associated minimal bi-invariant subspaces of $L^2(G)$ are described by minimal central projections with type I factors. Equality of the associated projections characterizes equivalence of the irreducible subrepresentations.
- **14.3.1–14.3.2, p. 278 (PDF 292).** For an irreducible subrepresentation of the left regular representation, the coefficients evaluated at the inverse are convolutions in $L^2(G)$. The corollary gives square integrability of all coefficients under 14.1.3.
- **Theorem 14.3.3 (1), pp. 278–279 (PDF 292–293).** There is a unique $d_\sigma>0$ with

$$
\int_G\varphi_{\xi,\eta}(s)\overline{\varphi_{\xi',\eta'}(s)}\,ds
=\frac{(\xi\mid\xi')\overline{(\eta\mid\eta')}}{d_\sigma}.
$$

**14.3.4, p. 279 (PDF 293)** names this Haar-dependent constant the formal dimension. **14.3.5–14.3.6, pp. 279–280 (PDF 293–294)** describe the associated subspace via a tensor product and Hilbert–Schmidt operators.

**Comparisons left open** ([S1 report, lines 669–690](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/blob/4996191fc9c2e2e988efa2bd8fb6de4dca58b3eb/literature/audits/S1_Verification_Report.md#L669-L690)). The archive starts from a coefficient of two possibly different nonzero vectors. Justify the passage to the diagonal hypothesis or to occurrence in the regular representation for this general $G$. Match the inner-product order and conjugation, the given regular bi-invariant Haar measure and the formal-degree convention. Recover the all-pairs `MemLp` assertion and explicit integrability of every product, for example by Cauchy–Schwarz once both factors are in $L^2$.

**Godement (1948).** No matching four-vector theorem was located in this paper. The compact-group discussion invokes orthogonality, and the remarks on Bargmann relations include a convolution identity for elementary functions of positive type. Neither passage supplies the archive statement.

#### Secondary comparisons modulo the centre

**Harish-Chandra VI, pp. 565, 569, 571–575.** Here $G$ is connected semisimple and $G^*=G/Z_0$ with $Z_0$ of finite index in the centre. For an irreducible unitary representation, the corollary to Lemma 3 assumes square integrability of one coefficient of a pair of nonzero vectors and gives the squared-norm integral for all pairs on $G^*$. Section 3, Theorem 1, p. 574, proves the product formula for equivalent representations and vanishing for inequivalent ones with matching characters on $Z_0$. The reference [4(b)] on pp. 565 and 571 points to a separate 1947 note (bibliography, p. 628). That note was not checked here.

Moore and Wolf, Trans. Amer. Math. Soc. 185 (1973), **§1, p. 445 and §2, pp. 446–447**, take a unimodular locally compact group $G$ with centre $Z$ and irreducible unitary representations. They use compatible Haar measures $dg=dz\,d\dot g$ on the group, centre and quotient.

- **Theorem A, p. 446.** Square integrability of the coefficient modulus on $G/Z$ for one pair of nonzero vectors is equivalent to the same property for every pair and to discrete occurrence in the representation induced from the central character.
- **Theorem B, p. 447.** For $m_i(g)=(\pi(g)\phi_i,\psi_i)$ under A, (1) integrates $m_1\overline{m_2}$ on $G/Z$ to $(\phi_1,\phi_2)\overline{(\psi_1,\psi_2)}/d(\pi)$ with $d(\pi)>0$. Equation (2) gives zero for inequivalent representations satisfying A with **equal central characters**. Scaling quotient Haar by $c>0$ scales $d$ by $c^{-1}$.

Moore and Wolf give no proof of A or B. They describe both as known and refer to Rieffel, their reference [15] (p. 447, bibliography p. 462).

**Rieffel, J. Funct. Anal. 3 (1969).** For a square-integrable irreducible representation of a Hilbert algebra, **Propositions 5.15, 6.1 and Definition 6.2, p. 289** identify the corresponding ideal in $\bar A$ with Hilbert–Schmidt operators and the original inner product with $d$ times their pairing. The formal dimension $d$ is the squared norm of a minimal element as in 6.1. **Corollary 6.6, p. 290** gives orthogonality for inequivalent representations. **Theorem 6.8, p. 291** gives the Hilbert–Schmidt pairing divided by $d$ for representative elements of one representation.

**Quotient comparison left open.** Rieffel's **Example 1.19, pp. 270–271** uses convolution on $C_c(G)$ and Haar $L^2(G)$. The remark after **Definition 6.4, p. 290** identifies the representative element with the conjugated coefficient. The gap concerns only the general $G/Z$ version. The archive integrates on $G$ itself. One possible step is to construct the Hilbert algebra or trace for a fixed central character and identify its quotient pairing (compare the introduction, p. 265).

### Analytic vectors and invariant subspaces

Harish-Chandra, Trans. Amer. Math. Soc. 75 (1953), *Representations of a semisimple Lie group on a Banach space. I*.

- **§7, Theorem 2, p. 209, and corollary, pp. 210–211.** For a Banach representation of a connected Lie group, a vector with analytic orbit has a local exponential expansion in the derived action. Its enveloping-algebra orbit has invariant closure.
- **Theorem 3, p. 220** gives density of analytic $K$-finite vectors in a Banach representation of a connected Lie group admitting a unique factorization by analytic subgroups $K,S$ with $K$ compact and $S$ quasi-nilpotent. Density alone does not imply analyticity of every $K$-finite vector.
- **§9, pp. 222–225.** For a connected semisimple group the author passes to the simply connected cover. Permissibility means scalar action on $D\cap Z$, where $D$ comes from the centre of the Lie algebra of $K$ and $Z$ is the group centre. For a permissible representation, **Theorem 4, p. 224** gives density of the sum of analytic parts of the types. Under the same hypothesis, **Lemma 30, pp. 224–225** gives density separately in each type for a $K$-stable subspace whose type sum is dense in the ambient space.
- **Lemma 34 and Theorem 5, pp. 228–229.** Under permissibility and finite-dimensionality of every isotypic space, all $K$-finite vectors are analytic. For the cyclic module generated by such a vector, closure and intersection relate its submodules to closed invariant subspaces of its closure. In the proof of Lemma 34, p. 228 cites Lemma 31 twice. The type-by-type density statement appears in Lemma 30, pp. 224–225. The printed cross-references are left as they stand.
- **§11, Theorem 6, p. 230.** The statement says irreducible Hilbert representation and the proof uses unitarity. In the irreducible unitary case the isotypic spaces are finite-dimensional and their sum is dense and consists of analytic vectors. **Theorem 8, pp. 231–232** identifies equivalence with infinitesimal equivalence for irreducible unitary representations. Its proof extends the given isomorphism with a positive norm factor.

**Comparisons left open**

- `PUB:KFiniteVectorsUnitary` — For the full group as Levi, check connectedness, irreducibility on the derived group and extension over the compact centre. Match the types, analytic charts, Lie stability and algebraic irreducibility of the finite vectors.
- `PUB:AdmissibleClosure` — Admissibility is given on the submodule. Check the connected group and relevant Levi, restriction to its derived group and extension of the central action. Establish invariance of the closure and recovery of its finite vectors without assuming ambient admissibility, cyclicity or irreducibility.
- `PUB:AdmissibleCoefficientsAnalytic` — Match `IsAdmRep` with permissibility, finite type dimensions and the compact central factor. Pass from analytic orbits to the coefficient pairing in the archive charts.
- `PUB:LeviSubmoduleDense` — Identify the flag Levi `leviOne`, its connectedness, irreducibility on restriction and extension of the central action. Show that the nonzero Lie-stable space of finite vectors has invariant closure for the whole Levi.
- `PUB:KFiniteAnalyticUJ` — For the full unitary group as Levi, check connectedness of the derived group, irreducibility of the unitary restriction and extension over the compact centre. Compare its finite vectors and orbit charts with `AnalyticOnUJ`.
- `PUB:InfinitesimalEquivalence` — Identify the compact-finite modules, check integrability of the central character and restriction in the reverse direction, and match the positive rescaling of the specified intertwiner.

### Global characters and integration

**Harish-Chandra, *Invariant eigendistributions on a semisimple Lie group*, Trans. Amer. Math. Soc. 119 (1965), §15, Theorem 2, p. 477, proof through p. 479.** The introduction (p. 457) treats invariant eigendistributions on connected semisimple $G$. Section 3 (p. 460) takes $G$ connected and reductive in the sense of its Lie algebra. On a completely invariant open set $\Omega$, an invariant distribution killed by a finite-codimensional ideal of the algebra of bi-invariant differential operators is represented by a locally integrable function analytic on $\Omega\cap G'$, where $G'$ is the regular set. An invariant eigendistribution on $G$ is a special case.

Knapp, *Representation Theory of Semisimple Groups* (1986), third printing, Princeton Landmarks edition (2001). Page references use this printing.

- **Theorem 10.2, p. 334, with the definition on pp. 333–334.** For linear connected reductive $G$, an admissible representation with multiplicities $n_\tau\le C\dim\tau$ has a global trace character. This includes the irreducible unitary and irreducible admissible cases. **Theorem 10.36, p. 372** states without proof the textbook form representing invariant eigendistributions by locally integrable functions real analytic on the regular set.
- For linear connected reductive $G$, **Theorem 5.22, pp. 130–131** gives finitely many conjugacy classes of $\theta$-stable Cartan subalgebras. Part (d) assigns each regular element to a unique corresponding Cartan subgroup class. **Proposition 5.27, p. 141** integrates continuous compactly supported functions using compatible measures on each Cartan and quotient, the squared absolute Weyl denominator and the reciprocal Weyl order. The display (5.27) on p. 142 belongs to an example.
- **Proposition 10.19, p. 353.** For parabolic $S=MAN$ and an irreducible unitary representation of $M$ with character density, the induced character has a locally integrable representative which can be nonzero only on Cartans conjugate in $G$ to Cartans of $MA$.

**Comparisons left open**

- `PUB:CharacterRegularity` ([S1 report, lines 1855–1858](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/blob/4996191fc9c2e2e988efa2bd8fb6de4dca58b3eb/literature/audits/S1_Verification_Report.md#L1855-L1858)) — Check the passage from the semisimple case to the archive's reductive $\mathrm U(p,q)$, including the centre. Check directly whether §3 applies, and match Knapp's linear connected reductive setting. Starting from `IsIrrAdm`, construct the invariant trace distribution for the given Haar measure and verify its differential-operator hypothesis. For `IsGlobalChar` ([`DiscreteSeriesCharacter.lean:133–137`](https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Development/AbelianVarietyTheory/PublishedTheorems/TwistedTraceFormula/DiscreteSeriesCharacter.lean#L133-L137)), verify `IsCharFn` and obtain a representative that is locally real analytic in the ambient matrix coordinates and pointwise invariant under conjugation on the regular semisimple set.
- `PUB:WeylIntegrationFormula` — Identify real Cartan representatives, centralizers, Haar and quotient measures, discriminant and nonzero Weyl orders. Check the conjugation direction and extend the formula to nonnegative measurable functions.
- `PUB:InducedCharacterSupport` ([S1 report, lines 1912–1922](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/blob/4996191fc9c2e2e988efa2bd8fb6de4dca58b3eb/literature/audits/S1_Verification_Report.md#L1912-L1922)) — Match the flag parabolic, the unitary inducing representation of $M$, its character density and the parameter on $A$. Match `leviOne` and the archive induction model with this construction. Compare `flagM` with the full $MA$ and pass to pointwise vanishing of the selected regular representative when no conjugate lies in `flagM`.

[bessel]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Development/AbelianVarietyTheory/PublishedTheorems/TwistedTraceFormula/BesselFormsTrivialNeBot.lean#L136
[upq]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Development/AbelianVarietyTheory/PublishedTheorems/AutomorphicForms₂/DiscreteSeriesUpqUniqueOfClassification.lean#L10
[herm]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Development/AbelianVarietyTheory/PublishedTheorems/TwistedTraceFormula/DiscreteSeriesHermitianUniqueOfClassification.lean#L13
[iff]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Development/AbelianVarietyTheory/PublishedTheorems/TwistedTraceFormula/DiscreteSeriesHermitianUniqueOfClassification.lean#L59

# Bound the sum of the period-map nullities from the frame estimates

At one shift a direction in the common target can occur in many images.
Count it once **in each word** in which it occurs. For example, nine equal
nonzero one-column maps have summed rank nine and joint rank one.

| Statement | Status |
| --- | --- |
| Finite complex estimate | Proved below. The centered Hilbert-space argument, upper root and strictness have a [Lean check](RankDefect.lean). |
| JustRH | Under the selected complex realization, transfer and Gram hypotheses in [§14][rows], the summed rank is at least $(1/2-O(\sqrt\sigma))\Delta$. |
| Archive | [Source-based proof](native.md) using the pinned producers and #16's strengthened simultaneous selection. The rank fraction tends to one and some native basis coefficient is nonzero at every sufficiently large indexed point. No original archive compilation here. |
| Printed Hypothesis 13.1 | Open. The native pivot leaves the printed evaluation and comparison, field, lattice, metric and height budget tests in [#46][pivot] outstanding. |

## Fixed-point lemma

Take finitely many complex linear maps $A_u:\mathbb C^{d_u}\to\mathcal H$
into a Hilbert space of dimension $D'$, with $\Delta=\sum_u d_u>0$.
Let $\rho:\mathcal H\to Y^\vee$ be onto, $1\le D=\dim Y\le D'$,
$\delta=1-D/D'$. For linear isomorphisms $I_u:\mathbb C^{d_u}\to X_u$
and complex linear $B_u:X_u\to Y^\vee$, require only

$$
 A_u\ker(B_u I_u)\subseteq\ker\rho .
$$

In particular $\rho A_u=\kappa_u B_u I_u$ suffices for **any** scalars,
including zero. This condition is on kernels in the given coordinates.
An inclusion of images alone would not give that condition.

Write $Q=\sum_u A_u A_u^*$ and $t=\operatorname{tr}Q$. Assume

$$
 \sum_u\|A_u^* A_u-I\|_{\rm HS}^2\le e\Delta,\qquad
 \operatorname{tr}(Q^2)\le(1+\eta)t^2/D',\qquad 0\le e<1,\quad\eta\ge0 .
$$

The manuscript takes $e\le1/4$. Put

$$
 r=\frac{\sum_u\dim\ker B_u}{\Delta},\qquad
 z=\frac{\sum_{B_u=0}d_u}{\Delta},\qquad
 q=\min\{1,\delta+\sqrt{\eta\delta(1-\delta)}\}.
$$

Then, for complex ranks,

$$
 z\le r\le R(e,q):=(1-e)q+
 \frac{e+\sqrt{e^2+4e(1-e)q(1-q)}}2,\qquad
 \sum_u\operatorname{rk}B_u\ge(1-R(e,q))\Delta .
$$

**Proof.** On the orthogonal direct sum of the sources set
$G=\bigoplus_u A_u^*A_u$ and $E=\bigoplus_u E_u$, where $E_u$ projects
orthogonally onto $\ker(B_u I_u)$. The off-diagonal Gram blocks are absent
from $G$. Cyclicity gives $\operatorname{tr}G=t$, and invertibility of $I_u$
gives $\operatorname{tr}E=r\Delta$ without a metric condition on $I_u$.
Pairing $G-I$ with $I$ gives $|t-\Delta|\le\sqrt e\,\Delta$, hence
$t\ge(1-\sqrt e)\Delta>0$.

Let $P$ project orthogonally onto $\ker\rho$. Since $PA_uE_u=A_uE_u$,
splitting the source into the ranges of $E_u$ and $I-E_u$ gives

$$
 \operatorname{tr}(EG)=\sum_u\|A_uE_u\|_{\rm HS}^2
 \le\sum_u\|PA_u\|_{\rm HS}^2=\operatorname{tr}(PQ).
 \tag{1}
$$

Use the centered target argument of [#22][22] in the upper direction.
The squared Hilbert–Schmidt norms of $P-\delta I$ and $Q-tI/D'$ are
$D'\delta(1-\delta)$ and at most $\eta t^2/D'$, respectively. Their
pairing is $\operatorname{tr}(PQ)-\delta t$. By Cauchy–Schwarz and
$0\le P\le I$, we have $\operatorname{tr}(PQ)/t\le q$.
For comparison, pairing $E$ directly with $G-I$ gives
$r-\sqrt{er}\le\operatorname{tr}(EG)/\Delta\le(1+\sqrt e)q$.

Now center the source too. Put $m=t/\Delta$. Orthogonality to $I$ gives

$$
 \|G-mI\|_{\rm HS}^2=\|G-I\|_{\rm HS}^2-\Delta(m-1)^2,\qquad
 \|E-rI\|_{\rm HS}^2=\Delta r(1-r).
$$

The centered pairing is $\operatorname{tr}(EG)-rt$. Dividing its
Cauchy–Schwarz bound by $t$, and using (1), yields

$$
 r-q\le r-\frac{\operatorname{tr}(EG)}t
 \le \sqrt{r(1-r)}\frac{\sqrt{e-(m-1)^2}}m
 \le\sqrt{\frac{e\,r(1-r)}{1-e}}.
 \tag{2}
$$

Indeed $e m^2-(1-e)(e-(m-1)^2)=(m-(1-e))^2$.
For $r>q$ square (2) to get

$$
 f(r)=r^2-[2(1-e)q+e]r+(1-e)q^2\le0 .
$$

Its upper root is $R$. We have $f(q)=-e q(1-q)\le0$ and
$f(1)=(1-e)(1-q)^2$. Thus $q\le R<1$ for $q<1$, and $R(e,1)=1$.
This also settles $r\le q$ directly. At $e=0$ we get $R=q$, and at
$q=0$ we get $R=e$. If $r=0$ the defect vanishes, and $r=1$ forces
$q=1$ by (2). Zero words contribute their entire dimension to the
kernel. Rank-nullity now gives both conclusions.

Since $\delta<1$, comparison with $1-\delta>0$ gives
$q<1\iff\delta<1/(1+\eta)$. Under this condition some word is nonzero.
The [§13 joint-image estimate][rank] already gives this threshold for
scalar rows. Even with just the kernel hypothesis, if all $B_u$ vanished,
the joint image of the $A_u$ would lie in $\ker\rho$, contradicting
$\operatorname{rk}Q\ge t^2/\operatorname{tr}(Q^2)\ge D'/(1+\eta)$.
The gain here is multiplicity. For $d_{\max}=\max_u d_u$ there are at
least $\lceil (1-R)\Delta/d_{\max}\rceil$ live words, and $d_u>R\Delta$
forces that particular word to be live. A designated base word needs a
separate test.

### Attainment and a limiting obstruction

Project $\mathbb C^2$ onto coordinate two. Use identity coordinates,
$B_u=\rho A_u$, and four separate columns, three $e_1/\sqrt 2$ and
one $\sqrt{3/2}\,e_2$. Then $G=\operatorname{diag}(1/2,1/2,1/2,3/2)$,
$E=\operatorname{diag}(1,1,1,0)$ and $Q=(3/2)I$.
Thus $t=3,\ m=3/4,\ \operatorname{tr}(Q^2)=9/2,\ \eta=0$,
$\delta=q=1/2$, and the squared diagonal error is $1=4e$.
Both traces in (1) are $3/2$. The centered target error is zero and
$G-mI=-(E-rI)$, both squared norms being $3/4$. Also $m=1-e$, so
(2) is equality throughout with gap $1/4$. The discriminant is $1/4$
and $z=r=R=3/4$. This attains the centered bound at these parameters.
The preliminary trace lower bound and uncentered comparison are slack.
No claim of general optimality or theta realization is needed.

Instead take equal numbers of unit columns on each axis. Then $G=I$,
$Q=(\Delta/2)I$, $e=\eta=0$ and $z=r=1/2$ for arbitrarily large
$\Delta$. Even the full-column size conditions below permit this
abstract example with $D^*=2$, $\vartheta=1$, $\tau=\alpha=\beta=0$,
and $\Delta\ge2/\sigma$. The ordered mixed sum is $\Delta^2/2-\Delta$.

## Printed application

At each required mesh point keep the chosen shift, embedding and **all**
its words. Assume the complex composite from [§7](../../JustRH/sec7_theta_chain.tex)
exists on the selected spaces, with the common conjugate-linear injection
$j$, seed, type and transfer hypotheses of [§14][rows]. This states the
complex part separately from rational descent. The two conjugations in
$\langle j(y),z\rangle$ make this linear in $y$, and independence of the
images of a basis under $j$ gives surjectivity of $\rho$. Transfer of
relations followed by unfolding gives $\ker L\subseteq\ker M$ on
$X_u\otimes Y$ in Proposition 14.3. Hence $M=\kappa_u L$ even if
$L=0$. Evaluating on $I_u x\otimes y$ gives the scalar rows above.
The filtration step uses 13.1 and is unnecessary here.

Assume the [full Gram and multiplicity bounds][gram] for these same
kernels, uniformly on the chosen windows. With $n_u$ full columns,
$\Delta_S=\sum n_u$, $\vartheta=\Delta/\Delta_S$ and
$\lambda=D^*/\Delta_S$, write $V_u=i_u I_u$. The isometries $V_u$
give $A_u^* A_w=V_u^*K_{uw}V_w$, contract the Hilbert–Schmidt norm,
and compress the identity to the identity. Thus $e=\tau^2/\vartheta$.
In $\operatorname{tr}(Q^2)=\sum_{u,w}\|A_u^*A_w\|_{\rm HS}^2$,
the diagonal contributes at most $(1+\sqrt e)^2\Delta$ by the triangle
inequality, and the ordered mixed sum at most $(1+\alpha)\Delta_S^2/D^*$.
Use $D'\le(1+\beta)D^*$ and the lower bound on $t$ to take

$$
 1+\eta=\frac{1+\beta}{(1-\sqrt e)^2}
 \left(\frac{1+\alpha}{\vartheta^2}
       +\frac{\lambda(1+\sqrt e)^2}{\vartheta}\right).
 \tag{3}
$$

For fixed $C_H>0$, $\sigma=x^{-C_H}$, the assumptions
$\tau+\alpha+\beta+1-\vartheta=o(\sigma)$ with nonnegative terms,
$\lambda\le\sigma$ and $D\ge D'/2$ give $\sqrt e=o(\sigma)$
(so eventually $e\le1/4$) and $\eta\le\sigma+o(\sigma)$.
Using $q\le\delta+\sqrt\eta/2$ and (2) gives uniformly

$$
 \frac{\sum_u\operatorname{rk}B_u}{\Delta}
 \ge\frac{D}{D'}-\tfrac12\sqrt\eta-\tfrac12\sqrt{e/(1-e)}
 \ge\tfrac12-O(\sqrt\sigma).
$$

This concerns retained source dimension. If also $\delta\to0$, the
rank fraction tends to one. The balanced example rules out that
conclusion from the printed bounds alone. No cutoff $H$, slope budget or unselected
shift enters this application.

## Scope and replay

On 15 December 2026 the clean Arithmon fork (`origin`) fetched
`jimjamzola/RH-Alpoge-Reconstruction` (`upstream`). The new branch
`agent/bound-period-map-rank-defect` started at
`4996191fc9c2e2e988efa2bd8fb6de4dca58b3eb`, the [#46][46] merge.
The requested diff from that pin in `JustRH manuscript audit` was empty.
[#50][50] was open on full-interval slope integration and source costs,
following [#34][34]. [#16][16] and [#38][38] remained open on
denominators and the printed/source dictionary. This audit leaves those
passages unchanged.

I searched both manuscripts, tracked public notes including JustRH PDF
text, audits, recent upstream issues and the four threads, and the
[pinned source](native.md) for sums of ranks or nullities, row compression,
trace defects and nonzero blocks. The closest statements found were
[§13][rank], the [long rank-at-one-place lemma][long] and native
[FrameLA1][la]. They control joint images given a bound on discarded
source dimension. Applying §13 to the individual kernels already gives
a weaker reverse constraint with $p=1-r$. The centered source calculation
keeps the trace and the factor $r(1-r)$. I found no equivalent bound
in this search.

From the worktree root, run

~~~sh
set -eo pipefail
p=audit/period_map_rank_defect
python3 -B "$p/check.py" | cmp - "$p/result.txt"
d=audit/period_map_correspondence/negative_controls
for prefix in '' aux_hecke_ descent_; do
    python3 -B "$d/${prefix}check.py" | cmp - "$d/${prefix}result.txt"
done
~~~

All four outputs matched. The [exact receipt](result.txt) records nine
synthetic fixtures, 1,554 ordered coordinate frames and 8,820 scalar
comparisons (6,882 accepted and 1,938 rejected). The grid compares the
direct inequality, the polynomial with the sign guard, and the radical
root. At the sharp example dropping $1/m$ in (2) fails. The broken
fixture takes $\rho=I$, $A=e_2$, $B=0$. It violates (1) and the
conclusion. A zero scalar with a live $B$ is allowed. No fixture
evaluates a selected period.

With `root=$PWD` set here, from an existing Lean 4.33.1 project with
Mathlib `0df444a360eaa60ab8c11dca51a86af692955474` run

~~~sh
lake env lean -j 1 "$root/audit/frame_rank_refinement/FrameRank.lean"
lake env lean -j 1 "$root/audit/period_map_rank_defect/RankDefect.lean"
~~~

Both compiled with Lean `819816b2e0a3bf405af45ae5c7af2491d8f5bee6`.
All four previous declarations and all five new ones (`centered`,
`upperRoot`, `sourceBound`, `strictCap`, `basisWitness`) reported only
`propext`, `Classical.choice` and `Quot.sound`. New imports are
`Mathlib.Analysis.InnerProductSpace.Basic`, `Mathlib.LinearAlgebra.Basis.Defs`,
`Mathlib.Tactic.Linarith` and `Mathlib.Tactic.Ring`. For `centered` use
the real Hilbert–Schmidt product divided by dimension, with $I,E,G$
on the source or $I,P,D'Q/t$ on the target (mean one, error $\eta$).
`sourceBound` takes the row trace inequality as input. `basisWitness`
takes a nonzero map in a dependent family. Matrix identities, compression
and the native application are paper proofs. Prepared with OpenAI Codex.

[rank]: ../../JustRH/sec13_period_slopes.tex#L61-L127
[rows]: ../../JustRH/sec14_bessel_periods.tex#L66-L117
[gram]: ../../JustRH/sec14_bessel_periods.tex#L119-L212
[long]: ../../manuscript/sec13_frame.tex#L122-L133
[la]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/HarderNarasimhan/StatementFrameF.lean#L11-L25
[pivot]: ../period_map_correspondence/period_map_descent.md
[22]: https://github.com/jimjamzola/RH-Alpoge-Reconstruction/pull/22
[46]: https://github.com/jimjamzola/RH-Alpoge-Reconstruction/pull/46
[50]: https://github.com/jimjamzola/RH-Alpoge-Reconstruction/pull/50
[34]: https://github.com/jimjamzola/RH-Alpoge-Reconstruction/issues/34
[16]: https://github.com/jimjamzola/RH-Alpoge-Reconstruction/issues/16
[38]: https://github.com/jimjamzola/RH-Alpoge-Reconstruction/issues/38

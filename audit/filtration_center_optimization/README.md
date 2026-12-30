# Optimize the filtration center in the automorphic period bound

In [Paper 2](../../Paper_2_Automorphic_Periods/Paper_2_Automorphic_Periods.pdf),
Proposition 2.4 bounds a deficit at a fixed accounting center $s$.
Keep that center in (7.49)–(7.51). In the proof of the mean bound, integrate
up to a common higher threshold. **It suffices to try zero and one displacement
per word.** In the rank-four example below, the original bound is $3/2$,
the full-interval bound is $1$, and the best intermediate bound is $1/2$,
attained by the target.

The result optimizes a specified upper bound. The actual slope lists or
the full tests (2.9) can give more information. The
[uniform criterion](uniform_application.md) keeps the quantifiers of §7.5.1.
It supplies no theta realization of Hypothesis 7.9.

## A. Cost of a common translation

Fix one admissible point, shift and nonempty finite family. Use the same
objects as in (2.7)–(2.8), (2.25), (2.30)–(2.36), with the uncompressed
unit test, $D'\ge D>0$, $d_W=\sum_u d_u$, $d_u>0$, and
$\langle X\rangle=\sum_u d_u X_u/d_W$. Write $b_t$ for the paper's
$\widehat t$. In particular

$$
\mathcal B=N_Txb(1+m^2/k)+2nm^2 b x^\varepsilon>0,\quad
K_0=\Gamma+\mathcal L-mAg+AP_T,\quad
s=K_0-b_t,\quad h_u=b_t-A\log T_u .
$$

This is the scale of (1.5). Costs per rank and slopes are in doubled
logarithmic units. $H>0$, $J$, the displacement $c$ and the margins below
are normalized by $\mathcal B$. Put
$b'_u=E_u-mAg+A(P_T-\log T_u)$ and $B_u^{\rm corr}=b'_u+R_u$.
For $c\ge0$ use $s_c=s+c\mathcal B$ and $H_c=H+c$.

**Translated source lemma.** With $J_u=J_u(0)$,

$$
\frac1{d_u}\sum_i(s_c+h_u-\lambda_i(N_u))_+
\le J_u(c):=I_u^{\rm len}-\mu(M_u^0)
       +\max\{U_u,B_u^{\rm corr}+c\mathcal B\}.
$$

Indeed (2.31)–(2.32) add
$2\sum_w\ell_w\lfloor z_{uw}\rfloor=\Gamma+\mathcal L-E_u-R_u$
to each reference slope. Inclusion bounds degrees on every subspace by
the scaled reference degrees. The full index then **subtracts**
$I_u^{\rm len}$ from the mean by (2.3). Thus for
$z_{ui}=\lambda_i(N_u)+A\log T_u$ we have

$$
z_{ui}\le V_u=K_0+U_u-B_u^{\rm corr},\qquad
\overline z_u=\mu(M_u^0)+K_0-B_u^{\rm corr}-I_u^{\rm len}.
$$

Since $s_c+h_u=K_0+c\mathcal B-A\log T_u$, the summand is
$(K_0+c\mathcal B-z_{ui})_+\le\max(K_0+c\mathcal B,V_u)-z_{ui}$.
Subtracting the displayed mean proves the lemma, including nonzero
rounding and preimage losses.

Define the margin $m_u=(U_u-B_u^{\rm corr})_+/\mathcal B$
(distinct from the count $m_u(r)$ in (2.13)), the normalized word cost
$j_u=J_u/\mathcal B$, and $J_0=\langle j_u\rangle\le J$.
The two branches of the maximum give exactly

$$
J(c):=\langle J_u(c)\rangle/\mathcal B
=J_0+\langle(c-m_u)_+\rangle,\qquad
j_u-m_u=(K_0-\overline z_u)/\mathcal B .
$$

Here $J$ without an argument remains the prescribed upper bound.
Each hinge is continuous, convex, nondecreasing, piecewise affine and
$1$-Lipschitz. Their weighted mean has all five properties. The right
derivative is $\sum_{m_u\le c}d_u/d_W$, and the left derivative for
$c>0$ uses $m_u<c$. Equal margins enter together, including at zero.

## B. Transfer and finite minimum

Take $q=q_*=D'/D$ or any fixed larger bound, $0<\chi\le1$ and $\eta\ge0$.
With the closed interval convention of (2.23), put

$$
F_\eta(t)=\frac{2t+\eta+\sqrt{\eta^2+4\eta t(1-t)}}{2(1+\eta)}
\quad(0\le t\le1),\qquad
g(v)=\min\{1,q F_\eta(\min\{1,v/\chi\})\}.
$$

Thus $F_0(t)=t$, $F_\eta(0)=\eta/(1+\eta)$ and $F_\eta(1)=1$.
For $\eta>0$, with $R$ the radical, the derivatives are
$(1+\eta(1-2t)/R)/(1+\eta)\ge0$ and $-2\eta^2/R^3$.
Both clips preserve concavity and monotonicity by composition.
In particular $g(1)=1$ since $q\ge1$ and $\chi\le1$.

**Theorem.** For every $c\ge0$,

$$
\frac{s-\mu(C)}{\mathcal B}\le
\Phi(c):=(H+c)g\left(\frac{J(c)}{H+c}\right)-c,\qquad
D_{\rm opt}:=\inf_{c\ge0}\Phi(c)=
\min_{c\in\{0\}\cup\{m_u:u\in W\}}\Phi(c).
$$

*Transfer.* Theorem 2.1 and Propositions 4.2–4.3 allow an arbitrary
real center. The arithmetic definition in (2.33) enters the cost and
accounting separately. Put $L_c=(H+c)\mathcal B$. Then
$s_c-L_c=s-H\mathcal B\le\mu_{\min}(C)$. The same $N_u,C,B_u,h_u$,
factorization $\rho A_u=B_{u,\iota} I_u$, metrics and Gram matrices
still give (2.7), (2.8) and (2.25), hence (2.22) with $T_0=\chi d_W$.
No map or row is rescaled.

At $a=s_c-r$, $0\le r\le L_c$, let $n_u(r)$ count the shifted source
slopes $\lambda_i(N_u)-h_u<a$ and $k_c(r)$ the target slopes below $a$.
By Lemma 4.1 and (4.2), the quotient by $(C_{\ge a})_\iota$ has dimension
$k_c(r)$ and the induced map from each block has rank at most $n_u(r)$.
Indeed $B_u$ carries $(N_u)_{\ge a+h_u}$ into $C_{\ge a}$. Thus (4.4)
and (3.14) give $k_c(r)/D\le K(n(r))/D\le g(\sum_u n_u(r)/d_W)$.
Ties remain in the high step.

The cutoff makes the integral of $k_c/D$ the mean positive deficit at
$s_c$, hence at least $s_c-\mu(C)$. The source integral divided by $d_W$
is the average per direction of
$\min\{L_c,(s_c+h_u-\lambda_i(N_u))_+\}$, at most $\mathcal B J(c)$
by A. Apply finite Jensen on the partition at the jumps with weights
equal to cell lengths divided by $L_c>0$. This gives
$s_c-\mu(C)\le L_c g(J(c)/(H+c))$. Returning to $s$ subtracts
exactly $c\mathcal B$. In particular the translated bound controls the
**signed mean**. It need not bound the original positive-part integral.

*Optimization.* For $h>0,j\ge0$ write $P(h,j)=h g(j/h)$. For a convex
combination of two pairs with coefficients $a,b$ and
$h=a h_1+b h_2$, the new ratio is the combination of $j_i/h_i$ with
weights $a h_1/h,b h_2/h$. Applying concavity and multiplying by $h$
proves joint concavity of $P$. Between consecutive distinct candidates
the pair $(H+c,J(c))$ is affine. Subtracting $c$ leaves a concave
function, bounded below by the lesser endpoint value. Constant cells
can have interior minimizers.

For $c\ge M=\max m_u$, $J(c)=J_0+c-\langle m_u\rangle$.
For $t\ge0$, with $h=H+c$, the ratio $(J(c)+t)/(h+t)$ mixes
$J(c)/h$ and $1$ with weights $h/(h+t),t/(h+t)$. Consequently
$P(h+t,J(c)+t)\ge P(h,J(c))+t g(1)$ and $\Phi(c+t)\ge\Phi(c)$.
This includes saturation and $M=0$. It proves the formula with at most
$|W|+1$ candidates. By monotonicity, for the same $q$,

$$
D_{\rm opt}\le\Phi(0)=H g(J_0/H)\le H g(J/H)=D_{\rm fil}.
$$

Use $D_{\rm opt}^+=\max(0,D_{\rm opt})$ for a nonnegative budget.
The two inequalities also hold for this replacement since $\Phi(0)\ge0$.

Sort by margin and group ties. With $d$ the accumulated dimension and
$p$ the accumulated sum of $d_um_u$ strictly before the group at $c$,
evaluate $J_0+(cd-p)/d_W$, then add the group. Include zero once.
This costs $O(|W|\log |W|)$ comparisons and arithmetic operations
apart from scalar evaluations, with no bit-complexity claim.

## Exact moments and the balanced case

For $\eta=0,\chi=1$ we have $\Phi(c)=\min(H,f(c))$ with
$f(c)=qJ(c)-c$. Its uncapped right derivative is
$q\sum_{m_u\le c}d_u/d_W-1$ and the left derivative uses strict inequality.
This gives the derivative of $\Phi$ wherever $f<H$. The convex function
$f$ is minimized exactly at weighted $1/q$-quantiles, i.e.

$$
\sum_{m_u<c}d_u\ \le d_W/q\ \le\sum_{m_u\le c}d_u.
$$

This also covers the boundary $c=0$, a jump across the quantile,
a plateau between groups, and the final ray for $q=1$. If $\min f\ge H$
every displacement minimizes $\Phi$. Otherwise the same quantiles
minimize it. A strict gain over the effective original bound is equivalent
to $\min f<\min(H,qJ_0)$, including a possible escape from saturation.

For $q=1$, directly and independently of the tail argument,

$$
J(c)-c=J_0-\langle\min(c,m_u)\rangle,\qquad
\boxed{D_{\rm opt}=\min\{H,J_0-\langle m_u\rangle\}}.
$$

The second entry is exactly
$(s-\langle\mu(N_u)-h_u\rangle)/\mathcal B$ by A, or
$(E_2+E_5+E_6+E_7)/\mathcal B$ by (7.49). Thus this branch also follows
by integrating the exact rank comparison through every source slope.
The mean margin is recovered **before** clipping. The change in the
nonnegative budget need not equal that margin.

For scalar data $H=1,q=3/2,J_0=1/4$ and all $m_u=1/4$, one obtains

| $c$ | $J(c)$ | $\Phi(c)$ |
|---:|---:|---:|
| 0 | 1/4 | 3/8 |
| 1/10 | 1/4 | 11/40 |
| 1/5 | 1/4 | 7/40 |
| 1/4 | 1/4 | 1/8 |
| 3/10 | 3/10 | 3/20 |

## C. Lattices attaining the improvement

Use $\mathbb Q$ and units of $\mathcal B$. An entry $a$ means an
orthogonal integral generator of squared length $\exp(-a\mathcal B)$.
These entries are exactly the normalized slopes, in decreasing order
after sorting. Indeed for any primitive rank-$r$ sublattice Cauchy–Binet
writes its squared covolume as a sum of products of $r$ squared lengths
times squared integral minors, at least the smallest such product. The
corresponding coordinate sublattice attains it. This uses (2.2), with
no missing factor two.

Take $N_u=M_u^0$ with standard finite lattices, and $U_u$ the actual
maximum slope. Set $b_p=f_w=c_{uw}=0$, $r_p=S_p$. For any fixed node
data of §2.7 take $\log T_u=P_T-mg$, $b_t=K_0=A(P_T-mg)$.
Then $s=h_u=b'_u=R_u=E_u=I_u^{\rm len}=0$ and (2.30)–(2.34) hold.
Take $Q=1$, $P_w=G_w=G_0=I$ in (2.14), so $a_\infty$ accounts for
the target metric. There is no need to identify it with $G_0$.

Use one Euclidean coordinate per source direction in the frame.
Each $A_u$ includes its block, $\rho$ projects onto the retained
coordinates and each $I_u$ identifies bases. The target carries those
coordinates' original lengths. Take $B_u$ to be the corresponding
integral projection on the block. The operator norm is one for each
nonzero map. The zero map is allowed in (2.7). Equation (2.8) holds,
$D'=d_W$, the capped sum is the identity and the mixed terms vanish.
Both bounds in (2.25) are equalities for $\chi=1,\eta=0$.
Use $J=J_0$ throughout. These are abstract one-point period data,
with free parameters as in §2.7, outside the prescribed theta construction.

* **Balanced.** Use $(a,-a)$, $a>0$, identity maps and $H=a$.
  Then $J_0=m_1=a$, $D_{\rm fil}=a$ and $D_{\rm opt}=0$,
  equal to the true loss. Keeping length $H\mathcal B$ at $c=a$
  would demand $\mu_{\min}(C)\ge0$, contradicted by the second slope.
  The absolute lower endpoint stays fixed only with the enlarged length.
* **Signed.** Replace the slopes by $(a,a)$. Now $J_0=0$ and
  $D_{\rm opt}=-a=(s-\mu(C))/\mathcal B$. Its nonnegative version is zero.
* **An intermediate endpoint beats both extremes.** Use blocks
  $(1,1,-2)$ and $(2)$, retaining the first and third coordinates of
  the first block. Then $D'=4,D=2,H=2$, the margins are $1,2$ and
  $j_u=1,0$. With weights $3/4,1/4$ the costs at $c=0,1,2$ are
  $3/4,3/4,3/2$. Hence $\Phi=3/2,1/2,1$ respectively. The target
  slopes $(1,-2)$ give loss $1/2$. The full-interval endpoint misses
  sharpness even with exact moments. Allowing the same frame the looser
  moment bound $\eta=1/8$ gives $\Phi(0)=\Phi(2)=2$ while
  $\Phi(1)=(2+\sqrt7)/3<7/4$. Thus even a saturated baseline and
  saturated full interval can hide a strict nonlinear improvement.

## Optional refinement using the truncated source integral

When the individual $j_u$ are known there is a stronger version of A
for (2.24). Put $\rho_u=\min(1,j_u/(H+m_u))$ and use

$$
J_{\rm tr}(c)=\left\langle \rho_u(H+c)+(1-\rho_u)(c-m_u)_+\right\rangle
\le J(c).
$$

Indeed $v=(\lambda_i(N_u)-h_u-s)/\mathcal B\le m_u$ and
$\overline{m_u-v}=j_u$. For $c\le m_u$,

$$
\min(H+c,(c-v)_+)\le\frac{H+c}{H+m_u}(m_u-v).
$$

Below $-H$ this follows by the cap, above $c$ by nonnegativity,
and between them the difference is $(m_u-c)(H+v)/(H+m_u)$.
Average and also cap by $H+c$. For $c\ge m_u$ the average is bounded by
$\min(H+c,j_u+c-m_u)$. These are exactly the two branches displayed
above. Each is at most the corresponding untruncated cost.
Apply B with initial cost $H\langle\rho_u\rangle$ and split each
weight in proportions $\rho_u,1-\rho_u$ between margins $0,m_u$.
Thus the same finite search works. This combines the chord in
[JustRH §13](../../JustRH/sec13_period_slopes.tex) with a moving threshold.

For instance take six zero slopes as one block and $(1,-1)$ as the
other, retaining three zeros and $-1$. With $H=1,q=2$ the ordinary
minimum is $1/2$ at zero. The truncated cost there is $1/8$,
giving $1/4$, the actual loss. No further translation can improve it.

## Relation to earlier work

The baseline is [5a695b7](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/tree/5a695b7518e8c81ba9a92c0bb457d55a9b291149).
[PR #22](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/pull/22)
centers a projector. [PR #28](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/pull/28)
charges the integral-source index and bounds a truncated deficit.
[Issue #34](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/issues/34)
and [PR #50](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/pull/50)
already integrate above the original mean and subtract the extension.
[PR #51](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/pull/51)
bounds summed nullities and addresses selection of nonzero maps.

More precisely, match the original centers, measure all lengths in
units of $\mathcal B$, and let $U$ be the common upper spread of JustRH
with index loss $\ell$. When $M=U$ and $J_0-\langle m_u\rangle=\ell$,
$J(U)=U+\ell$. In the common exact regime $e=\eta=0,\chi=1$,
(13.7) gives $q\min(H+U,U+\ell)-U$. Taking the additional trivial
cutoff bound $H$ gives exactly $\Phi(U)$. For equal margins the only
other candidate is zero. In general the functions used for nonzero
Gram errors differ. The $s$ of Paper 2 need not be the original
source mean of JustRH. [§14](../../JustRH/sec14_bessel_periods.tex)
and [§18](../../JustRH/sec18_assembly.tex) use their own asymptotic
hypotheses and budget.

There is also a formal check on the signs if the real tables of (2.31)
are free. Add the same finitely supported $v_w$ to $f_w$ and every
$c_{uw}$, with $2\sum_w e_w\ell_w v_w=c\mathcal B$. This leaves
$z_{uw},R_u,N_u$ unchanged, raises $\mathcal L$ and every $E_u$ by
$c\mathcal B$, and produces exactly $s_c,J_u(c)$ in (2.33).
The term $-\mathcal L$ in (2.38) then supplies the subtraction.
This reparametrization is unnecessary for the proof and need not be
allowed by the prescribed tables of §§7.3 and 7.5.2.

The new step relative to those arguments is the finite choice among
word-dependent upper endpoints for **one** common threshold, including
the nonlinear trace branch and the uniform tests below. The perspective
identity itself is elementary. A search of these papers, the
[frame](../frame_rank_refinement/README.md),
[index](../period_integrality_cost/README.md) and
[full-interval](../full_interval_slopes/README.md) audits, and the
linked discussions found no such optimization there. This is a scoped
comparison, with no claim of general priority.

For the alternative to (7.54), the exact feasibility test and verification
commands see [uniform application](uniform_application.md) and
[replay](verification.md).

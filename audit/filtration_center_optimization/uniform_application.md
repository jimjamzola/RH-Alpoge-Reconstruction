# An alternative uniform sufficient condition

All notation and pointwise bounds are in the [main note](README.md).
References are to [Paper 2](../../Paper_2_Automorphic_Periods/Paper_2_Automorphic_Periods.pdf).
Here use $q=q_{\rm dim}(x)\ge D'/D$ throughout, including in $g$,
$\Delta$ and the feasibility test. Replacing the actual ratio by this
upper bound preserves the inequality by monotonicity.

## Three levels of information

**A. One realization.** The minimizing $c$ may be selected after seeing
the actual margins. It can differ between mesh points. All words at one
threshold use the same target step. For instance, for two unit lines
mapping to the respective coordinates of a unit plane by the identity
frame, the target count at threshold $1$ is two. Using source thresholds
$1,0$ gives total count one and invalidates the rank bound.

**B. Prescribed envelope.** In addition to (7.52), prescribe a nonempty
set of displacements $C_x\subseteq[0,\infty)$ containing zero and a
finite nonnegative function $J_{\rm env}(x,c)$ for $c\in C_x$.
These choices precede windows, prime pairs and mesh points. Require
each selected realization to certify $J_x(c)\le J_{\rm env}(x,c)$
simultaneously on $C_x$. One may always intersect the envelope with
$J(x)+c$ by (7.57) and the Lipschitz bound. Do so below. Suppress $x$
and put

$$
\Psi(c)=(H+c)g(J_{\rm env}(x,c)/(H+c))-c,\quad
D_{\rm env}=\inf_{c\in C_x}\Psi(c),\quad
D_{\rm use}=\max(0,D_{\rm env}).
$$

Require a finite infimum for all $x$ (automatic for the finite choices
below). Monotonicity and the pointwise theorem give, at each selected node,

$$
(s-\mu(C))/\mathcal B\le D_{\rm env}\le D_{\rm use}
\le H g(J/H)=D_{\rm fil}.
$$

The first inequality holds because the left side is a lower bound for
every $\Psi(c)$. A generic envelope need not have a finite set of
minimizers. One can instead prescribe a nonnegative function $D_{\rm use}$
and require a witness $\Phi_x(c)\le D_{\rm use}(x)$ at each node, using
the actual data there. The function must be fixed in advance. In both
versions a signed bound may be retained separately in the mean estimate.

**C. Dimension tails.** Prescribe $m_0\ge0$ and $0\le\omega\le1$ as
functions of $x$. Suppose at each selected node at least $\omega d_W$
directions belong to words with $m_u\ge m_0$. Since
$(c-m_u)_+=c-\min(c,m_u)$, we may take

$$
J_{\rm env}(x,c)=J+(1-\omega)c+\omega(c-m_0)_+.
$$

Before replacing $J_0$ by $J$ the same inequality holds with $J_0$.
This has just the margins $0,m_0$. Thus
$D_{\rm use}=\max(0,\min(D_{\rm fil},\Psi(m_0)))$ with

$$
\Psi(m_0)=(H+m_0)g\left(\frac{J+(1-\omega)m_0}{H+m_0}\right)-m_0 .
$$

At exact moments $\eta=0,\chi=1$ the second candidate is
$\min(H,qJ-[1-q(1-\omega)]m_0)$. For $m_0>0$ and $0<qJ<H$,
$\omega>1-1/q$ gives a strict gain of
$\min(qJ,[1-q(1-\omega)]m_0)$ after clipping. When $qJ\ge H$
the saving before clipping must exceed $qJ-H$ to leave saturation.
For $J=0$ the nonnegative allowance cannot decrease. These comparisons
use the uniform baseline. A loose $J$ need not yield an improvement over
a tighter pointwise computation.

For several certified tails at $0<t_1<\cdots<t_k$ with lower fractions
$\omega_i$, let $r_i=\max_{j\ge i}\omega_j$, $r_0=1$, $r_{k+1}=0$,
$t_0=0$. Assign mass $r_i-r_{i+1}$ to $t_i$ for $0\le i\le k$.
Indeed $\langle\min(c,m_u)\rangle$ is the integral up to $c$ of the
dimension fraction with $m_u\ge t$. On $(t_{i-1},t_i]$ this fraction is
at least $r_i$. The discrete law has exactly those step heights.
Use its hinges with initial cost $J$ in B. This avoids counting
overlapping tails twice.

## Translated (7.59)

Write $K=J_x(c)$, or the prescribed upper value for an envelope test.
Put $h=H+c$, $j_c=\min(1,K/(\chi h))$, $z_c=(E+c)/(qh)$.
For $\Psi_K=h\min(1,qF_\eta(j_c))-c$ the complete decision is

| Range | Necessary and sufficient for $\Psi_K\le E$ |
|---|---|
| $E\ge H$ | Always |
| $E+c<0$ | Never |
| $E+c=0$ | $K=0$ and $\eta=0$ |
| $0<E+c<h$ | $j_c\le z_c$ and $\eta z_c(1-z_c)\le(z_c-j_c)^2$ |

The zero case uses $F_\eta(0)=\eta/(1+\eta)$ and $F_\eta(j)\ge j$.
In the last case the outer clip cannot help, so we require
$F_\eta(j_c)\le z_c$ with $0<z_c<1$. The roots of
$(t-j_c)^2-\eta t(1-t)$ are given by (2.23) with the two signs of
the radical. The polynomial is nonpositive at $j_c$. For $\eta>0$
and $0<j_c<1$ this is strict, so the guard $j_c\le z_c$ eliminates
the smaller root and everything below it. For $j_c=0$ the smaller
root is zero and $z_c>0$ excludes it. For $j_c=1$ the guard fails.
For $\eta=0$ the root is double and the guard alone suffices.
Nothing changes for $\chi=1$. The result tests the bound with the
chosen $q$, and is only sufficient for the actual mean loss.

For rational inputs and a finite candidate law, test the disjunction
over its candidates by rational arithmetic alone. For comparison with
the nonnegative allowance require also $E\ge0$. This disjunction is
exact because a minimum is attained. It need not decide a comparison
with the infimum of an arbitrary envelope. To check both uniform
inequalities below at once use

$$
E=\min\left((1-\delta)H,\,
x^{5\varepsilon}-R-A_\infty-P_f-Q_0+V_\infty+
\sum_{p\in P}(l_p+t_p)\right).
$$

Rationality of the actual arithmetic quantities is not asserted.

## D. Substitution in the arithmetic implication

For arbitrarily small $0<\varepsilon<1/52$ fix the constants and
functions of §7.5.1 and the additional bounds above. For **every**
$x\ge x_*$ keep their domains and ranges and use

$$
\begin{aligned}
\Delta&=q_{\rm dim}\eta/(1+\eta),\\
R+D_{\rm use}+A_\infty+P_f+Q_0-V_\infty
 -\sum_{p\in P}(l_p+t_p)&\le x^{5\varepsilon},\\
\delta\le\chi,\quad q_{\rm dim}\le C_0,\quad
\Delta\le1-\delta,\qquad D_{\rm use}&\le(1-\delta)H,\\
R\le(1-\delta)x^{5\varepsilon},\qquad J&\le C_0x^{5\varepsilon},\\
\max(A_\infty,Q_0)&\le C_0x^\varepsilon .
\end{aligned}
$$

This changes the filtration entry in (7.53) and both occurrences in
(7.54), equivalently (2.42) and the relative margin in (2.43).
The original $H,J$ still satisfy (2.36), (7.57) at the nodes. In
particular there is no replacement of the rate bound on $J$ by a
rate bound on a translated cost, or of $H$ by $H+c$ in the relative
margin.

With this one choice, require arbitrarily large $Y$ with (7.55),
one admissible prime pair throughout each window and, at every mesh
point including both endpoints, one common shift and nonempty family
satisfying **all** of §§7.5.2–7.5.5 plus the certificate above.
This is an alternative to Hypothesis 7.9.

**Implication.** The original proof through the Gram and height
comparisons in Theorem 7.10 gives the inputs of B. Keep (7.44) and
both terms in (7.45), including the extra length of
$\Xi_{uw}/\Xi'_{uw}$. The normalized mean estimate just proved
replaces the use of (2.37) in Corollary 2.5 and Proposition 7.8.
The five terms $E_2+E_3+E_5+E_6+E_7$ still sum to $s-\mu(C)$.
No individual change to $E_3$, $b_t$, $\Gamma$, $\mathcal L$ or the
correction tables is made. The rank comparison at zero source
deficit still gives $h_{\rm obs}\ge D(1-\Delta)$ by Corollary 2.2.
Thus (2.40) and (7.58) retain the same local allowances. In (7.51)
use (2.21) and the local bounds, with $J_w\ge0,c_w=0$ off $P$.
Consequently

$$
E_1/\mathcal B\le R,\quad
E_4/\mathcal B\le A_\infty+P_f+Q_0-V_\infty-\sum_{p\in P}(l_p+t_p).
$$

Adding gives (1.5). The prime pair and mesh still give Paper 1,
Hypothesis 6.1, so the same conditional conclusion of Theorem 7.10
follows by Paper 1, Theorem 6.2. This is a conventional proof.
Appendix B.3's existing Lean certificate uses the original numerical
threshold. The alternative need not supply that certificate.

## E. What remains to be estimated

For a useful tail one needs simultaneous control of
$U_u-E_u+mAg-A(P_T-\log T_u)-R_u$ from below by $m_0\mathcal B$
on enough **selected dimension**, with the original upper cost in
(7.57). One possible route is to upper-bound $E_u+R_u$ from the
actual local tables, prove a lower bound on $\mu(M_u^0)$ on that
subfamily, and use $U_u\ge\mu_{\max}(M_u^0)\ge\mu(M_u^0)$.
A directly certified choice of $U_u$ meeting both inequalities also
suffices. Merely inflating $U_u$ cannot improve the optimized value,
since each $J_u(c)$ is nondecreasing in it.

Another sufficient input uses only two upper bounds. If
$(K_0-Z_G)/\mathcal B\le A_0$ and every $m_u\le M_0$, uniformly
with $M_0\ge0$, then $J_x(M_0)\le A_0+M_0$ by A. Test just zero and
$M_0$. In the balanced case the signed mean bound alone suffices
by the closed form, without controlling an upper endpoint.

The [base slope audit](../base_maximal_slope/README.md) provides
an upper estimate within its base model. The correction estimate in
[JustRH §16](../../JustRH/sec16_finite_correction.tex) requires its own
realization. Neither supplies the joint lower tail above for (7.42),
the selected kernel lattices and the actual periods. Even (7.57) in
isolation allows zero margins. One still needs the actual coefficient
and period identities, orbit gains, terminal inclusions or their full
index cost, Bessel and Gram bounds, heights and cutoff, signed local
estimates and simultaneous windows. No positive native tail or
solution of Hypothesis 7.9 is claimed.

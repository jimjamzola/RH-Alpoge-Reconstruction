import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.LinearAlgebra.Basis.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

open scoped RealInnerProductSpace
namespace RankDefect

-- Use the real Hilbert-Schmidt product divided by dimension on each side.
variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]

theorem centered (I E G : H) (r m e : ℝ)
    (hi : ⟪I, I⟫ = 1) (he : ⟪E, I⟫ = r) (hp : ⟪E, E⟫ = r)
    (hg : ⟪G, I⟫ = m) (hd : ‖G - I‖ ^ 2 ≤ e) :
    (r * m - ⟪E, G⟫) ^ 2 ≤ r * (1-r) * (e - (m-1)^2) := by
  have hc : ⟪E - r • I, G - m • I⟫ = -(r * m - ⟪E, G⟫) := by
    rw [inner_sub_left, inner_sub_right, inner_sub_right, real_inner_smul_right,
      real_inner_smul_left, real_inner_smul_left, real_inner_smul_right,
      real_inner_comm G I, he, hi, hg]
    ring
  have hE : ‖E - r • I‖ ^ 2 = r * (1-r) := by
    rw [← real_inner_self_eq_norm_sq, inner_sub_left, inner_sub_right, inner_sub_right,
      real_inner_smul_right, real_inner_smul_left, real_inner_smul_left, real_inner_smul_right,
      real_inner_comm E I, he, hi, hp]
    ring
  have hG : ‖G - m • I‖ ^ 2 ≤ e - (m-1)^2 := by
    rw [← real_inner_self_eq_norm_sq, inner_sub_left, inner_sub_right, inner_sub_right,
      real_inner_smul_right, real_inner_smul_left, real_inner_smul_left, real_inner_smul_right,
      real_inner_comm G I, hg, hi]
    rw [← real_inner_self_eq_norm_sq, inner_sub_left, inner_sub_right, inner_sub_right,
      real_inner_comm G I, hg, hi] at hd
    linarith
  have h := pow_le_pow_left₀ (abs_nonneg _) (abs_real_inner_le_norm (E - r • I) (G - m • I)) 2
  rw [sq_abs, hc, neg_sq, mul_pow] at h
  rw [← hE]
  exact h.trans (mul_le_mul_of_nonneg_left hG (sq_nonneg _))

noncomputable def cap (e q : ℝ) :=
  (1-e)*q + (e + Real.sqrt (e^2 + 4*e*(1-e)*q*(1-q)))/2

theorem upperRoot {r q e : ℝ} (he : 0 ≤ e) (he' : e < 1) (hq : 0 ≤ q) (hq' : q ≤ 1)
    (h : q < r → (1-e)*(r-q)^2 ≤ e*r*(1-r)) : r ≤ cap e q := by
  let d := e^2 + 4*e*(1-e)*q*(1-q)
  have hd : e^2 ≤ d := by
    unfold d
    have := sub_pos.mpr he'
    have := sub_nonneg.mpr hq'
    exact le_add_of_nonneg_right (by positivity)
  have hs : e ≤ Real.sqrt d := (Real.sqrt_sq he).symm.le.trans (Real.sqrt_le_sqrt hd)
  unfold cap
  rcases le_or_gt r q with hle | hgt
  · linarith [mul_nonneg he (sub_nonneg.mpr hq')]
  have hsq : (2*r - 2*(1-e)*q - e)^2 ≤ d := by
    unfold d
    linarith only [h hgt]
  have hle := Real.sqrt_le_sqrt hsq
  rw [Real.sqrt_sq_eq_abs] at hle
  linarith only [(le_abs_self _).trans hle]

theorem sourceBound (I E G : H) {r m e q : ℝ}
    (hi : ⟪I, I⟫ = 1) (hE : ⟪E, I⟫ = r) (hp : ⟪E, E⟫ = r)
    (hg : ⟪G, I⟫ = m) (hd : ‖G - I‖ ^ 2 ≤ e)
    (hr : 0 ≤ r) (hr' : r ≤ 1) (hm : 0 < m) (he : 0 ≤ e) (he' : e < 1)
    (hq : 0 ≤ q) (hq' : q ≤ 1) (hrow : ⟪E,G⟫ ≤ q*m) : r ≤ cap e q := by
  apply upperRoot he he' hq hq'
  intro hgt
  have h₁ := pow_le_pow_left₀ (mul_nonneg (sub_nonneg.mpr hgt.le) hm.le)
    (show (r-q)*m ≤ r*m - ⟪E,G⟫ by linarith) 2
  have h₂ := mul_le_mul_of_nonneg_left (h₁.trans (centered I E G r m e hi hE hp hg hd))
    (sub_nonneg.mpr he'.le)
  have h₃ := mul_nonneg (mul_nonneg hr (sub_nonneg.mpr hr')) (sq_nonneg (m-(1-e)))
  apply le_of_mul_le_mul_right _ (pow_pos hm 2)
  linarith only [h₂, h₃]

theorem strictCap {e q : ℝ} (he : 0 ≤ e) (he' : e < 1) (hq' : q < 1) :
    cap e q < 1 := by
  have ha := sub_pos.mpr he'
  have hb := sub_pos.mpr hq'
  have hp : 0 < 2 - 2*(1-e)*q - e := by linarith [mul_pos ha hb]
  have hs : Real.sqrt (e^2 + 4*e*(1-e)*q*(1-q)) < 2 - 2*(1-e)*q - e := by
    apply (Real.sqrt_lt' hp).2
    linarith only [mul_pos ha (pow_pos hb 2)]
  unfold cap
  linarith

theorem basisWitness {K W R κ : Type*} [Field K] [AddCommGroup R] [Module K R]
    {X : W → Type*} [∀ u, AddCommGroup (X u)] [∀ u, Module K (X u)]
    {ι : W → Type*} (b : ∀ u, Module.Basis (ι u) K (X u)) (c : Module.Basis κ K R)
    (B : ∀ u, X u →ₗ[K] R →ₗ[K] K) (h : ∃ u, B u ≠ 0) :
    ∃ (u : W) (j : ι u) (k : κ), B u (b u j) (c k) ≠ 0 := by
  obtain ⟨u, hu⟩ := h
  by_contra! hz
  apply hu
  apply (b u).ext
  intro j
  apply c.ext
  exact fun k => hz u j k

#print axioms centered
#print axioms upperRoot
#print axioms sourceBound
#print axioms strictCap
#print axioms basisWitness

end RankDefect

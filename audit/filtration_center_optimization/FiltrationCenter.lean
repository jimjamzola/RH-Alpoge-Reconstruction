import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.GCongr

/-! Scalar filtration bounds. The paper's lattice comparison, spectral
transfer and arithmetic realization are external inputs. -/
namespace FiltrationCenter
noncomputable section

/-- Single slope, before taking the mean in Proposition 2.4. -/
theorem translatedSourceCost {z K U b r t : ℝ} (hz : z ≤ K + U - b - r) :
    max (K + t - z) 0 ≤ K - b - r + max U (b + r + t) - z := by
  apply max_le
  · linarith [le_max_right U (b + r + t)]
  · linarith [le_max_left U (b + r + t)]

theorem marginDecomposition {B c U b : ℝ} (hB : 0 < B) (hc : 0 ≤ c) :
    max U (b + c * B) = max U b + B * max (c - max (U - b) 0 / B) 0 := by
  rw [mul_max_of_nonneg _ _ hB.le, mul_sub, mul_div_cancel₀ _ hB.ne', mul_zero]
  rcases le_total U b with h | h
  · rw [max_eq_right h, max_eq_right (sub_nonpos.mpr h), sub_zero,
      max_eq_left (mul_nonneg hB.le hc), max_eq_right (by nlinarith : U ≤ b + c * B)]
    ring
  · rw [max_eq_left h, max_eq_left (sub_nonneg.mpr h), add_max, add_zero]
    rw [max_comm U]
    congr 1
    ring

def ConcaveNN (g : ℝ → ℝ) : Prop :=
  ∀ x y a b : ℝ, 0 ≤ x → 0 ≤ y → 0 ≤ a → 0 ≤ b → a + b = 1 →
    a * g x + b * g y ≤ g (a * x + b * y)

def P (g : ℝ → ℝ) (h j : ℝ) := h * g (j / h)

variable {g : ℝ → ℝ} {a b h k j l : ℝ}

theorem perspectiveConcave (hg : ConcaveNN g) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hh : 0 < h) (hk : 0 < k) (hj : 0 ≤ j) (hl : 0 ≤ l)
    (hs : 0 < a * h + b * k) :
    a * P g h j + b * P g k l ≤ P g (a * h + b * k) (a * j + b * l) := by
  have H := hg (j/h) (l/k) (a*h/(a*h+b*k)) (b*k/(a*h+b*k))
    (by positivity) (by positivity) (by positivity) (by positivity)
    (by rw [← add_div, div_self hs.ne'])
  rw [show a*h/(a*h+b*k)*(j/h) + b*k/(a*h+b*k)*(l/k) =
      (a*j+b*l)/(a*h+b*k) by field_simp] at H
  unfold P
  refine le_trans (le_of_eq ?_) (mul_le_mul_of_nonneg_left H hs.le)
  rw [mul_add (a*h+b*k), ← mul_assoc (a*h+b*k), mul_div_cancel₀ _ hs.ne',
      ← mul_assoc (a*h+b*k), mul_div_cancel₀ _ hs.ne']
  ring

def phi (g : ℝ → ℝ) (H : ℝ) (J : ℝ → ℝ) (c : ℝ) :=
  P g (H+c) (J c) - c

variable {H x y c : ℝ} {J : ℝ → ℝ}

theorem translatedCostConcaveOnCell (hg : ConcaveNN g) (hH : 0 < H)
    (hx : 0 ≤ x) (hy : 0 ≤ y) (hj : 0 ≤ J x) (hl : 0 ≤ J y)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hab : a+b = 1)
    (hc : c = a*x + b*y) (hJ : J c = a*J x + b*J y) :
    a * phi g H J x + b * phi g H J y ≤ phi g H J c := by
  have e : a*(H+x)+b*(H+y) = H+c := by nlinarith
  have hn : 0 ≤ c := hc.symm ▸ add_nonneg (mul_nonneg ha hx) (mul_nonneg hb hy)
  have p := perspectiveConcave hg ha hb (add_pos_of_pos_of_nonneg hH hx)
    (add_pos_of_pos_of_nonneg hH hy) hj hl (by rw [e]; positivity)
  rw [e, ← hJ] at p
  unfold phi
  linarith

theorem translatedCostMonotoneTail (hg : ConcaveNN g) (h1 : g 1 = 1)
    (hH : 0 < H) (hx : 0 ≤ x) (hxy : x ≤ y) (hj : 0 ≤ J x)
    (ht : J y = J x + (y-x)) : phi g H J x ≤ phi g H J y := by
  have h := sub_nonneg.mpr hxy
  have p := perspectiveConcave (a := 1) (b := y-x) (k := 1) hg zero_le_one h
    (add_pos_of_pos_of_nonneg hH hx) zero_lt_one hj zero_le_one
    (by linarith)
  rw [show 1*(H+x)+(y-x)*1 = H+y by ring, one_mul (J x), mul_one, ← ht,
    show P g 1 1 = 1 by simp [P, h1]] at p
  unfold phi
  linarith

variable {ι : Type*} [Fintype ι] (w m : ι → ℝ) (J₀ : ℝ)

def cost (t : ℝ) := J₀ + ∑ i, w i * max (t - m i) 0

def breaks (m : ι → ℝ) : Finset ℝ := insert 0 (Finset.univ.image m)

theorem costCell (hx : x ≤ c) (hy : c ≤ y) (hab : a+b = 1)
    (hc : c = a*x + b*y) (gap : ∀ i, m i ≤ x ∨ y ≤ m i) :
    cost w m J₀ c = a * cost w m J₀ x + b * cost w m J₀ y := by
  unfold cost
  rw [mul_add, mul_add b, Finset.mul_sum, Finset.mul_sum, add_add_add_comm,
    ← add_mul, hab, one_mul, ← Finset.sum_add_distrib]
  congr 1
  apply Finset.sum_congr rfl
  intro i _
  rcases gap i with h | h
  · rw [max_eq_left (sub_nonneg.mpr (h.trans hx)), max_eq_left (sub_nonneg.mpr h),
        max_eq_left (sub_nonneg.mpr (h.trans (hx.trans hy)))]
    rw [hc]
    linear_combination w i * m i * hab
  · rw [max_eq_right (sub_nonpos.mpr (hy.trans h)),
        max_eq_right (sub_nonpos.mpr (hx.trans (hy.trans h))),
        max_eq_right (sub_nonpos.mpr h)]
    ring

theorem costTail (hw : ∑ i, w i = 1) (hxy : x ≤ y) (hm : ∀ i, m i ≤ x) :
    cost w m J₀ y = cost w m J₀ x + (y-x) := by
  have e : ∀ i, w i * max (y - m i) 0 =
      w i * max (x - m i) 0 + w i * (y-x) := by
    intro i
    rw [max_eq_left (sub_nonneg.mpr ((hm i).trans hxy)),
      max_eq_left (sub_nonneg.mpr (hm i))]
    ring
  simp only [cost, e, Finset.sum_add_distrib, ← Finset.sum_mul, hw, one_mul, add_assoc]

/-- A single candidate minimizes over the entire nonnegative ray. -/
theorem finiteBreakpointMinimum (hg : ConcaveNN g) (h1 : g 1 = 1) (hH : 0 < H)
    (hw : ∀ i, 0 ≤ w i) (hs : ∑ i, w i = 1) (hm : ∀ i, 0 ≤ m i) (hJ : 0 ≤ J₀) :
    ∃ z ∈ breaks m, 0 ≤ z ∧ ∀ t : ℝ, 0 ≤ t →
      phi g H (cost w m J₀) z ≤ phi g H (cost w m J₀) t := by
  let f := phi g H (cost w m J₀)
  have hz : (0 : ℝ) ∈ breaks m := by simp [breaks]
  have nn : ∀ t ∈ breaks m, 0 ≤ t := by
    intro t ht
    rcases Finset.mem_insert.mp ht with rfl | ht
    · exact le_rfl
    obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp ht
    exact hm i
  have nj : ∀ t, 0 ≤ cost w m J₀ t := fun t =>
    add_nonneg hJ (Finset.sum_nonneg fun i _ => mul_nonneg (hw i) (le_max_right _ _))
  obtain ⟨z, hz', hmin⟩ := Finset.exists_min_image (breaks m) f ⟨0,hz⟩
  refine ⟨z, hz', nn z hz', ?_⟩
  intro t ht
  have inside : ∀ i, m i ∈ breaks m := by intro i; simp [breaks]
  let L := (breaks m).filter (· ≤ t)
  have hL : L.Nonempty := ⟨0, Finset.mem_filter.mpr ⟨hz,ht⟩⟩
  let u := L.max' hL
  obtain ⟨hu, hut⟩ := Finset.mem_filter.mp (L.max'_mem hL)
  have left : ∀ i, m i ≤ t → m i ≤ u := fun i h =>
    Finset.le_max' L _ (Finset.mem_filter.mpr ⟨inside i,h⟩)
  by_cases eq : u = t
  · rw [← eq]; exact hmin u hu
  let R := (breaks m).filter (t ≤ ·)
  by_cases hR : R.Nonempty
  · let v := R.min' hR
    obtain ⟨hv, htv⟩ := Finset.mem_filter.mp (R.min'_mem hR)
    have gap : ∀ i, m i ≤ u ∨ v ≤ m i := by
      intro i
      rcases le_total (m i) t with h | h
      · exact Or.inl (left i h)
      · exact Or.inr (Finset.min'_le R _ (Finset.mem_filter.mpr ⟨inside i,h⟩))
    have den : 0 < v-u := sub_pos.mpr ((lt_of_le_of_ne hut eq).trans_le htv)
    let a := (v-t)/(v-u)
    let b := (t-u)/(v-u)
    have ha : 0 ≤ a := div_nonneg (sub_nonneg.mpr htv) den.le
    have hb : 0 ≤ b := div_nonneg (sub_nonneg.mpr hut) den.le
    have hab : a+b = 1 := by unfold a b; field_simp; ring
    have ht' : t = a*u+b*v := by unfold a b; field_simp; ring
    have p := translatedCostConcaveOnCell hg hH (nn u hu) (nn v hv) (nj u) (nj v)
      ha hb hab ht' (costCell w m J₀ hut htv hab ht' gap)
    calc
      f z = a * f z + b * f z := by rw [← add_mul, hab, one_mul]
      _ ≤ a * f u + b * f v := add_le_add (mul_le_mul_of_nonneg_left (hmin u hu) ha)
        (mul_le_mul_of_nonneg_left (hmin v hv) hb)
      _ ≤ f t := p
  · have all : ∀ i, m i ≤ u := by
      intro i
      apply left
      exact le_of_not_ge fun h => hR ⟨m i, Finset.mem_filter.mpr ⟨inside i,h⟩⟩
    exact (hmin u hu).trans (translatedCostMonotoneTail hg h1 hH (nn u hu) hut (nj u)
      (costTail w m J₀ hs hut all))

/-- Balanced exact moments. The lower bound is attained at any upper margin. -/
theorem balancedMinimum (hH : 0 < H) (hw : ∀ i, 0 ≤ w i) (hs : ∑ i, w i = 1)
    (hx : 0 ≤ x) (hm : ∀ i, m i ≤ x) :
    let f := phi (fun t => min 1 t) H (cost w m J₀)
    f x = min H (J₀ - ∑ i, w i * m i) ∧ ∀ t, 0 ≤ t → f x ≤ f t := by
  let f := phi (fun t => min 1 t) H (cost w m J₀)
  have e : ∀ t, 0 ≤ t → f t = min H (cost w m J₀ t - t) := by
    intro t ht
    have hp := add_pos_of_pos_of_nonneg hH ht
    change (H+t)*min 1 (cost w m J₀ t / (H+t)) - t = _
    rw [mul_min_of_nonneg _ _ hp.le, mul_one, mul_div_cancel₀ _ hp.ne', ← min_sub_sub_right,
      add_sub_cancel_right]
  have base : ∀ t, J₀ + ∑ i, w i * (t - m i) - t = J₀ - ∑ i, w i * m i := by
    intro t
    simp only [mul_sub, Finset.sum_sub_distrib, ← Finset.sum_mul, hs, one_mul]
    ring
  have att : f x = min H (J₀ - ∑ i, w i * m i) := by
    rw [e x hx, ← base x]
    simp only [cost, max_eq_left (sub_nonneg.mpr (hm _))]
  refine ⟨att, ?_⟩
  intro t ht
  change f x ≤ f t
  rw [att, e t ht, ← base t]
  apply min_le_min le_rfl
  unfold cost
  gcongr with i
  · exact hw i
  · exact le_max_left _ _

def F (η j : ℝ) :=
  (2*j + η + Real.sqrt (η^2 + 4*η*j*(1-j))) / (2*(1+η))

/-- The nontrivial branch of (7.59), with z already translated. -/
theorem translatedFeasibility {η z : ℝ} (he : 0 ≤ η) (hj : 0 ≤ j) (hj' : j ≤ 1)
    (hz : 0 < z) (hz' : z < 1) :
    F η j ≤ z ↔ j ≤ z ∧ η*z*(1-z) ≤ (z-j)^2 := by
  let R := η^2 + 4*η*j*(1-j)
  let v := 2*(1+η)*z - (2*j+η)
  have nn : 0 ≤ 4*η*j*(1-j) := by
    have := sub_nonneg.mpr hj'
    positivity
  have hr : 0 ≤ R := add_nonneg (sq_nonneg _) nn
  have root := Real.sq_sqrt hr
  have hroot := Real.sqrt_nonneg R
  have iden : v^2 - R = 4*(1+η)*((z-j)^2 - η*z*(1-z)) := by unfold v R; ring
  have hp : 0 < 4*(1+η) := by positivity
  unfold F
  rw [div_le_iff₀ (by positivity : 0 < 2*(1+η))]
  change 2*j + η + Real.sqrt R ≤ _ ↔ _
  constructor
  · intro h
    have hv : Real.sqrt R ≤ v := by unfold v; linarith
    have low : η ≤ Real.sqrt R := by
      by_contra! hlt
      unfold R at root hroot hlt
      nlinarith
    constructor
    · nlinarith [mul_nonneg he (sub_nonneg.mpr hz'.le)]
    · have hsq := pow_le_pow_left₀ hroot hv 2
      have hh : 0 ≤ 4*(1+η)*((z-j)^2 - η*z*(1-z)) := by linarith
      exact sub_nonneg.mp (nonneg_of_mul_nonneg_right hh hp)
  · rintro ⟨hjz,hpoly⟩
    have hv : 0 ≤ v := by
      by_cases h : j = z
      · rw [h] at hpoly
        have hzero : η = 0 := by
          by_contra! hne
          have hpos := mul_pos (mul_pos (lt_of_le_of_ne he (Ne.symm hne)) hz)
            (sub_pos.mpr hz')
          nlinarith
        unfold v
        rw [h,hzero]
        linarith
      · have d := lt_of_le_of_ne hjz h
        have aux : 0 ≤ η*j*(1-j) := by nlinarith
        have diff : (z-j)*v = ((z-j)^2 - η*z*(1-z)) +
            (1+η)*(z-j)^2 + η*j*(1-j) := by unfold v; ring
        apply nonneg_of_mul_nonneg_right _ (sub_pos.mpr d)
        rw [diff]
        exact add_nonneg (add_nonneg (sub_nonneg.mpr hpoly) (by positivity)) aux
    have hh := mul_nonneg hp.le (sub_nonneg.mpr hpoly)
    have hrt : Real.sqrt R ≤ v := Real.sqrt_le_iff.mpr ⟨hv, by linarith⟩
    unfold v at hrt
    linarith

def rad (η j : ℝ) := η^2 + 4*η*j*(1-j)

theorem radLower {η : ℝ} (he : 0 ≤ η) (hj : 0 ≤ j) (hu : j ≤ 1) :
    η^2 ≤ rad η j := by
  unfold rad
  have := sub_nonneg.mpr hu
  exact le_add_of_nonneg_right (by positivity)

theorem Fmono {η : ℝ} (he : 0 ≤ η) (hx : 0 ≤ x) (hxy : x ≤ y) (hy : y ≤ 1) :
    F η x ≤ F η y := by
  have h := radLower he (hx.trans hxy) hy
  let r := Real.sqrt (rad η y)
  have hr : r ^ 2 = rad η y := Real.sq_sqrt ((sq_nonneg _).trans h)
  have hr' : η ≤ r := Real.le_sqrt_of_sq_le h
  have d := sub_nonneg.mpr hxy
  have k : 0 ≤ 2-x-y := by linarith
  have aux : 0 ≤ 4*(y-x)*(η*(2-x-y)+(y-x)+(r-η)) := by
    have := sub_nonneg.mpr hr'
    positivity
  have cmp : Real.sqrt (rad η x) ≤ 2*(y-x) + r := by
    apply Real.sqrt_le_iff.mpr
    constructor
    · linarith
    · unfold rad at hr ⊢
      linarith
  apply div_le_div_of_nonneg_right _ (by positivity)
  change 2*x + η + Real.sqrt (rad η x) ≤ 2*y + η + r
  linarith

theorem Fmix {η : ℝ} (he : 0 ≤ η) (hx : 0 ≤ x) (hx' : x ≤ 1)
    (hy : 0 ≤ y) (hy' : y ≤ 1) (ha : 0 ≤ a) (hb : 0 ≤ b) (hab : a+b = 1) :
    a * F η x + b * F η y ≤ F η (a*x + b*y) := by
  let r := Real.sqrt (rad η x)
  let s := Real.sqrt (rad η y)
  have hr : r ^ 2 = rad η x := Real.sq_sqrt ((sq_nonneg _).trans (radLower he hx hx'))
  have hs : s ^ 2 = rad η y := Real.sq_sqrt ((sq_nonneg _).trans (radLower he hy hy'))
  have e : rad η (a*x+b*y) - (a*r+b*s)^2 =
      a*b*((r-s)^2 + 4*η*(x-y)^2) := by
    unfold rad at hr hs ⊢
    rw [show b = 1-a by linarith]
    linear_combination -a * hr - (1-a) * hs
  have pos : 0 ≤ a*b*((r-s)^2 + 4*η*(x-y)^2) := by positivity
  have cmp : a*r + b*s ≤ Real.sqrt (rad η (a*x+b*y)) :=
    Real.le_sqrt_of_sq_le (by linarith)
  unfold F
  rw [← mul_div_assoc, ← mul_div_assoc, ← add_div]
  apply div_le_div_of_nonneg_right _ (by positivity)
  change a*(2*x+η+r)+b*(2*y+η+s) ≤ 2*(a*x+b*y)+η+Real.sqrt (rad η (a*x+b*y))
  linarith [congrArg (fun t => t * η) hab]

def spectral (η χ q t : ℝ) := min 1 (q * F η (min 1 (t / χ)))

theorem spectralConcave {η χ q : ℝ} (he : 0 ≤ η) (hχ : 0 < χ) (hq : 1 ≤ q) :
    ConcaveNN (spectral η χ q) := by
  intro u v a b hu hv ha hb hab
  let x := min 1 (u/χ)
  let y := min 1 (v/χ)
  have hx : 0 ≤ x := le_min zero_le_one (by positivity)
  have hy : 0 ≤ y := le_min zero_le_one (by positivity)
  have hx' : x ≤ 1 := min_le_left _ _
  have hy' : y ≤ 1 := min_le_left _ _
  have top : ∀ s t : ℝ, s ≤ 1 → t ≤ 1 → a*s+b*t ≤ 1 := by
    intro s t hs ht
    nlinarith
  have hxy : a*x+b*y ≤ min 1 ((a*u+b*v)/χ) := by
    apply le_min (top _ _ hx' hy')
    rw [add_div, mul_div_assoc, mul_div_assoc b]
    exact add_le_add (mul_le_mul_of_nonneg_left (min_le_right _ _) ha)
      (mul_le_mul_of_nonneg_left (min_le_right _ _) hb)
  unfold spectral
  apply le_min (top _ _ (min_le_left _ _) (min_le_left _ _))
  calc
    _ ≤ a*(q*F η x) + b*(q*F η y) :=
      add_le_add (mul_le_mul_of_nonneg_left (min_le_right _ _) ha)
        (mul_le_mul_of_nonneg_left (min_le_right _ _) hb)
    _ = q*(a*F η x + b*F η y) := by ring
    _ ≤ _ := mul_le_mul_of_nonneg_left ((Fmix he hx hx' hy hy' ha hb hab).trans
      (Fmono he (by positivity) hxy (min_le_left _ _))) (by linarith)

theorem spectralOne {η χ q : ℝ} (he : 0 ≤ η) (hχ : 0 < χ) (hc : χ ≤ 1) (hq : 1 ≤ q) :
    spectral η χ q 1 = 1 := by
  have f : F η 1 = 1 := by
    unfold F
    rw [sub_self, mul_zero, add_zero, Real.sqrt_sq he]
    apply (div_eq_iff (by positivity : 2*(1+η) ≠ 0)).mpr
    ring
  unfold spectral
  rw [min_eq_left ((one_le_div hχ).mpr hc), f, mul_one, min_eq_left hq]

theorem spectralMinimum {η χ q : ℝ} (he : 0 ≤ η) (hχ : 0 < χ)
    (hc : χ ≤ 1) (hq : 1 ≤ q) (hH : 0 < H)
    (hw : ∀ i, 0 ≤ w i) (hs : ∑ i, w i = 1) (hm : ∀ i, 0 ≤ m i) (hJ : 0 ≤ J₀) :
    ∃ z ∈ breaks m, 0 ≤ z ∧ ∀ t : ℝ, 0 ≤ t →
      phi (spectral η χ q) H (cost w m J₀) z ≤ phi (spectral η χ q) H (cost w m J₀) t :=
  finiteBreakpointMinimum w m J₀ (spectralConcave he hχ hq)
    (spectralOne he hχ hc hq) hH hw hs hm hJ

theorem spectralFeasibility {η χ q E : ℝ} (he : 0 ≤ η) (hχ : 0 < χ)
    (hq : 1 ≤ q) (hH : 0 < H) (hc : 0 ≤ c) (hj : 0 ≤ J c)
    (hlo : 0 < E+c) (hhi : E < H) :
    let j := min 1 (J c / (χ*(H+c)))
    let z := (E+c) / (q*(H+c))
    phi (spectral η χ q) H J c ≤ E ↔ j ≤ z ∧ η*z*(1-z) ≤ (z-j)^2 := by
  let j := min 1 (J c / (χ*(H+c)))
  let z := (E+c) / (q*(H+c))
  have hp : 0 < H+c := by positivity
  have hq' : 0 < q := by linarith
  have hd : 0 < q*(H+c) := by positivity
  have hz : 0 < z := div_pos hlo hd
  have hz' : z < 1 := (div_lt_one hd).mpr (by nlinarith)
  have hj' : 0 ≤ j := le_min zero_le_one (by positivity)
  refine Iff.trans ?_ (translatedFeasibility he hj' (min_le_left _ _) hz hz')
  unfold phi P spectral
  rw [show J c / (H+c) / χ = J c / (χ*(H+c)) by field_simp, sub_le_iff_le_add, mul_min_of_nonneg _ _ hp.le,
    mul_one, min_le_iff, or_iff_right (by linarith : ¬ H+c ≤ E+c), le_div_iff₀ hd]
  ring_nf

/-- Weighted mean version of A, with b = b'_u, r = R_u and t = c B. -/
theorem sourceMean {z : ι → ℝ} {K U b r t μ I : ℝ}
    (hw : ∀ i, 0 ≤ w i) (hs : ∑ i, w i = 1)
    (cap : ∀ i, z i ≤ K + U - b - r)
    (mean : ∑ i, w i * z i = μ + K - b - r - I) :
    ∑ i, w i * max (K + t - z i) 0 ≤ I - μ + max U (b+r+t) := by
  apply le_trans (Finset.sum_le_sum fun i _ =>
    mul_le_mul_of_nonneg_left (translatedSourceCost (t := t) (cap i)) (hw i))
  simp only [mul_sub, Finset.sum_sub_distrib, ← Finset.sum_mul, hs, mean]
  linarith

#print axioms translatedSourceCost
#print axioms marginDecomposition
#print axioms perspectiveConcave
#print axioms translatedCostConcaveOnCell
#print axioms translatedCostMonotoneTail
#print axioms costCell
#print axioms costTail
#print axioms finiteBreakpointMinimum
#print axioms balancedMinimum
#print axioms translatedFeasibility
#print axioms radLower
#print axioms Fmono
#print axioms Fmix
#print axioms spectralConcave
#print axioms spectralOne
#print axioms spectralMinimum
#print axioms spectralFeasibility
#print axioms sourceMean

end
end FiltrationCenter

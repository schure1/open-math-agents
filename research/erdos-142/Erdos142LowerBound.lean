import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Periodic
import Mathlib.Tactic.Abel
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.MeasureTheory.Constructions.Polish.Basic
import Mathlib.Analysis.Normed.Group.AddCircle
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.MeasureTheory.Integral.Pi
import Mathlib.Tactic
import Mathlib.Combinatorics.Additive.AP.Three.Defs
import Mathlib.MeasureTheory.Integral.Average
import Mathlib.Probability.Moments.Variance
import Mathlib.Dynamics.Ergodic.AddCircle
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Order.Lattice.Nat

/-!
# Explicit lower bound for three-term progression-free sets
Partial progress on Erdős Problem 142.

Lean 4.33.1 and Mathlib 0df444a360eaa60ab8c11dca51a86af692955474.
Main theorem: Erdos142LowerBound.r3_lower_bound.
-/

section
/-! The potential inequality and area comparison in the optimized torus block.
The three geometric alternatives in `potential_gap` are the conclusions of the
modular midpoint analysis in the companion written proof. -/

namespace Erdos142TorusHinge

noncomputable def hinge (g s : ℝ) : ℝ := max 0 (s - (1 / 2 + g / 2))

noncomputable def potential (g s u : ℝ) : ℝ :=
  2 * s ^ 2 + 8 * s + (10 / g) * hinge g s + 2 * u ^ 2

private theorem no_integer_between (j m : ℤ) (hl : (m : ℝ) < j)
    (hr : (j : ℝ) < (m : ℝ) + 1) : False := by
  have hl' : m < j := by exact_mod_cast hl
  have hr' : j < m + 1 := by exact_mod_cast hr
  omega

private theorem no_integer_between_values (j m : ℤ) {l u : ℝ}
    (hl : (m : ℝ) = l) (hu : (m : ℝ) + 1 = u)
    (hjl : l < j) (hju : (j : ℝ) < u) : False := by
  exact no_integer_between j m (hl.symm ▸ hjl) (hu.symm ▸ hju)

theorem no_upward_two_lower {c sx sz ty ax az uy qy : ℝ} {j : ℤ}
    (hx : |ax| < 1 / 4 - c / 3 + c * sx)
    (hz : |az| < 1 / 4 - c / 3 + c * sz)
    (hy : |uy| < c / 3 - c * ty)
    (hs : 2 * ty = sx + sz) (hq : qy = 1 / 4 ∨ qy = 3 / 4)
    (ha : ax + az - 2 * (uy + qy) = (j : ℝ)) : False := by
  have hscaled : 2 * (c * ty) = c * sx + c * sz := by linear_combination c * hs
  obtain ⟨hxl, hxu⟩ := abs_lt.mp hx
  obtain ⟨hzl, hzu⟩ := abs_lt.mp hz
  obtain ⟨hyl, hyu⟩ := abs_lt.mp hy
  have hlow : -(1 / 2 : ℝ) < ax + az - 2 * uy := by nlinarith only [hscaled, hxl, hzl, hyu]
  have hhigh : ax + az - 2 * uy < 1 / 2 := by nlinarith only [hscaled, hxu, hzu, hyl]
  rcases hq with rfl | rfl
  · exact no_integer_between_values j (-1) (l := -1) (u := 0) (by norm_num) (by norm_num)
      (by linarith only [hlow, ha]) (by linarith only [hhigh, ha])
  · exact no_integer_between_values j (-2) (l := -2) (u := -1) (by norm_num) (by norm_num)
      (by linarith only [hlow, ha]) (by linarith only [hhigh, ha])

theorem no_upward_mixed {c sx tz ty ax uz uy qz qy : ℝ} {j : ℤ}
    (hx : |ax| < 1 / 4 - c / 3 + c * sx) (hz : |uz| < c / 6 + c * tz)
    (hy : |uy| < c / 3 - c * ty)
    (hs : 2 * ty = 1 / 2 + sx + tz)
    (hqz : qz = 1 / 4 ∨ qz = 3 / 4) (hqy : qy = 1 / 4 ∨ qy = 3 / 4)
    (ha : ax + (uz + qz) - 2 * (uy + qy) = (j : ℝ)) : False := by
  have hscaled : 2 * (c * ty) = c / 2 + c * sx + c * tz := by linear_combination c * hs
  obtain ⟨hxl, hxu⟩ := abs_lt.mp hx
  obtain ⟨hzl, hzu⟩ := abs_lt.mp hz
  obtain ⟨hyl, hyu⟩ := abs_lt.mp hy
  have hlow : -(1 / 4 : ℝ) < ax + uz - 2 * uy := by nlinarith only [hscaled, hxl, hzl, hyu]
  have hhigh : ax + uz - 2 * uy < 1 / 4 := by nlinarith only [hscaled, hxu, hzu, hyl]
  rcases hqz with rfl | rfl <;> rcases hqy with rfl | rfl
  · exact no_integer_between_values j (-1) (l := -1) (u := 0) (by norm_num) (by norm_num)
      (by linarith only [hlow, ha]) (by linarith only [hhigh, ha])
  · exact no_integer_between_values j (-2) (l := -2) (u := -1) (by norm_num) (by norm_num)
      (by linarith only [hlow, ha]) (by linarith only [hhigh, ha])
  · exact no_integer_between_values j 0 (l := 0) (u := 1) (by norm_num) (by norm_num)
      (by linarith only [hlow, ha]) (by linarith only [hhigh, ha])
  · exact no_integer_between_values j (-1) (l := -1) (u := 0) (by norm_num) (by norm_num)
      (by linarith only [hlow, ha]) (by linarith only [hhigh, ha])

private theorem hinge_gap_nonneg {g x y z : ℝ} (h : 2 * y ≤ x + z) :
    0 ≤ hinge g x + hinge g z - 2 * hinge g y := by
  unfold hinge
  rcases le_total 0 (y - (1 / 2 + g / 2)) with hy | hy
  · rw [max_eq_right hy]
    linarith [le_max_right 0 (x - (1 / 2 + g / 2)),
      le_max_right 0 (z - (1 / 2 + g / 2))]
  · rw [max_eq_left hy]
    linarith [le_max_left 0 (x - (1 / 2 + g / 2)),
      le_max_left 0 (z - (1 / 2 + g / 2))]

private theorem hinge_gap_of_opposite_bands {g x y z : ℝ} (hg : 0 < g)
    (hx : x ≤ 1 / 2) (hz : 1 / 2 + g ≤ z) (hy : 2 * y = x + z) :
    g / 2 ≤ hinge g x + hinge g z - 2 * hinge g y := by
  have hx' : x - (1 / 2 + g / 2) ≤ 0 := by linarith
  have hz' : 0 ≤ z - (1 / 2 + g / 2) := by linarith
  unfold hinge
  rw [max_eq_left hx', max_eq_right hz']
  rcases le_total 0 (y - (1 / 2 + g / 2)) with h | h
  · rw [max_eq_right h]
    linarith
  · rw [max_eq_left h]
    linarith

theorem potential_gap {g sx sy sz ax az ux uy uz : ℝ}
    (hg : 0 < g) (hsx : 0 ≤ sx) (hsy : 0 ≤ sy) (hsz : 0 ≤ sz)
    (hvertical : 2 * sy ≤ sx + sz) (hax : |ax| < 1) (haz : |az| < 1)
    (huy : |uy| < 1 / 4)
    (hcase : 1 ≤ sx + sz - 2 * sy ∨
      (2 * sy = sx + sz ∧ ((sx ≤ 1 / 2 ∧ 1 / 2 + g ≤ sz) ∨
        (sz ≤ 1 / 2 ∧ 1 / 2 + g ≤ sx) ∨
        (2 * uy = ux + uz ∧ ax - az = ux - uz)))) :
    (sx - sz) ^ 2 + (ax - az) ^ 2 ≤
      potential g sx ux + potential g sz uz - 2 * potential g sy uy := by
  have hsquare : (sx - sz) ^ 2 ≤ 2 * sx ^ 2 + 2 * sz ^ 2 - 4 * sy ^ 2 := by
    have hprod := mul_nonneg (show 0 ≤ sx + sz - 2 * sy by linarith)
      (show 0 ≤ sx + sz + 2 * sy by linarith)
    nlinarith only [hprod]
  have hlinear : 0 ≤ 8 * (sx + sz - 2 * sy) := by linarith
  have hfactor : 0 ≤ 10 / g := by positivity
  have hhinge : 0 ≤ (10 / g) * (hinge g sx + hinge g sz - 2 * hinge g sy) :=
    mul_nonneg hfactor (hinge_gap_nonneg hvertical)
  have hlocal : -(1 / 4 : ℝ) ≤ 2 * ux ^ 2 + 2 * uz ^ 2 - 4 * uy ^ 2 := by
    have hu := abs_lt.mp huy
    have hprod := mul_nonneg (show 0 ≤ 1 / 4 - uy by linarith [hu.2])
      (show 0 ≤ 1 / 4 + uy by linarith [hu.1])
    nlinarith only [hprod, sq_nonneg ux, sq_nonneg uz]
  have hhorizontal : (ax - az) ^ 2 ≤ 4 := by
    have hx := abs_lt.mp hax
    have hz := abs_lt.mp haz
    have hprod := mul_nonneg (show 0 ≤ 2 - (ax - az) by linarith [hx.2, hz.1])
      (show 0 ≤ 2 + (ax - az) by linarith [hx.1, hz.2])
    nlinarith only [hprod]
  have hdecompose : potential g sx ux + potential g sz uz - 2 * potential g sy uy =
      (2 * sx ^ 2 + 2 * sz ^ 2 - 4 * sy ^ 2) + 8 * (sx + sz - 2 * sy) +
      (10 / g) * (hinge g sx + hinge g sz - 2 * hinge g sy) +
      (2 * ux ^ 2 + 2 * uz ^ 2 - 4 * uy ^ 2) := by
    unfold potential
    ring
  rw [hdecompose]
  rcases hcase with hwrap | ⟨hmean, hcase⟩
  · linarith only [hsquare, hhinge, hlocal, hhorizontal, hwrap]
  · rcases hcase with ⟨hx, hz⟩ | ⟨hz, hx⟩ | ⟨humean, hdist⟩
    · have hgap := mul_le_mul_of_nonneg_left (hinge_gap_of_opposite_bands hg hx hz hmean) hfactor
      have heq : (10 / g) * (g / 2) = 5 := by
        field_simp
        norm_num
      rw [heq] at hgap
      linarith only [hsquare, hlinear, hgap, hlocal, hhorizontal]
    · have hmean' : 2 * sy = sz + sx := hmean.trans (add_comm sx sz)
      have hgap := mul_le_mul_of_nonneg_left (hinge_gap_of_opposite_bands hg hz hx hmean') hfactor
      have heq : (10 / g) * (g / 2) = 5 := by
        field_simp
        norm_num
      rw [heq, add_comm (hinge g sz) (hinge g sx)] at hgap
      linarith only [hsquare, hlinear, hgap, hlocal, hhorizontal]
    · have heq : (ax - az) ^ 2 = 2 * ux ^ 2 + 2 * uz ^ 2 - 4 * uy ^ 2 := by
        rw [hdist]
        nlinarith only [congrArg (fun t : ℝ => t ^ 2) humean]
      linarith only [hsquare, hlinear, hhinge, heq]

theorem optimized_area_gt_prior : (71 / 240 : ℝ) < 1 / 2 - 1 / (2 * Real.sqrt 6) := by
  have hs : 0 < Real.sqrt 6 := Real.sqrt_pos.2 (by norm_num)
  have hsq : (Real.sqrt 6) ^ 2 = 6 := Real.sq_sqrt (by norm_num)
  have hlt : (120 : ℝ) / 49 < Real.sqrt 6 := by
    by_contra! h
    have hp := mul_nonneg (show 0 ≤ (120 : ℝ) / 49 - Real.sqrt 6 by linarith)
      (show 0 ≤ (120 : ℝ) / 49 + Real.sqrt 6 by linarith)
    nlinarith only [hp, hsq]
  have hfrac : (1 : ℝ) / (2 * Real.sqrt 6) < 49 / 240 := by
    apply (div_lt_iff₀ (show 0 < 2 * Real.sqrt 6 by positivity)).2
    linarith only [hlt]
  linarith only [hfrac]

end Erdos142TorusHinge

#print axioms Erdos142TorusHinge.no_upward_two_lower
#print axioms Erdos142TorusHinge.no_upward_mixed
#print axioms Erdos142TorusHinge.potential_gap
#print axioms Erdos142TorusHinge.optimized_area_gt_prior
end

section
/-! A two-band block in the unit torus and its modular-midpoint estimates. -/

namespace Erdos142TorusBlock

abbrev Torus2 := UnitAddCircle × UnitAddCircle

noncomputable def lowerWidth (c s : ℝ) : ℝ :=
  min (1 / 4) (1 / 4 - c / 3 + c * s)

noncomputable def upperWidth (c t : ℝ) : ℝ :=
  min (1 / 8) (min (c / 6 + c * t) (c / 3 - c * t))

def Lower (c s a : ℝ) : Prop :=
  0 < s ∧ s ≤ 1 / 2 ∧ |a| < lowerWidth c s

def Upper (c g s a q : ℝ) : Prop :=
  g < s - 1 / 2 ∧ s - 1 / 2 < 1 / 3 ∧
    (q = 1 / 4 ∨ q = 3 / 4) ∧ |a - q| < upperWidth c (s - 1 / 2)

def liftRegion (c g : ℝ) : Set (ℝ × ℝ) :=
  {p | Lower c p.1 p.2 ∨ ∃ q, Upper c g p.1 p.2 q}

def torusMap (p : ℝ × ℝ) : Torus2 :=
  (p.1, p.2)

def block (c g : ℝ) : Set Torus2 :=
  torusMap '' liftRegion c g

/-- A real lift of a block point and its horizontal displacement from the arc center. -/
@[ext] structure Lift (c g : ℝ) where
  s : ℝ
  a : ℝ
  u : ℝ
  valid : (Lower c s a ∧ u = a) ∨ ∃ q, Upper c g s a q ∧ u = a - q

variable {c g : ℝ}

def Lift.toTorus (x : Lift c g) : Torus2 :=
  torusMap (x.s, x.a)

theorem Lift.toTorus_mem (x : Lift c g) : x.toTorus ∈ block c g := by
  refine ⟨(x.s, x.a), ?_, rfl⟩
  rcases x.valid with h | ⟨q, h, _⟩
  · exact Or.inl h.1
  · exact Or.inr ⟨q, h⟩

theorem exists_lift {p : Torus2} (hp : p ∈ block c g) :
    ∃ x : Lift c g, x.toTorus = p := by
  obtain ⟨⟨s, a⟩, h, rfl⟩ := hp
  rcases h with h | ⟨q, h⟩
  · exact ⟨⟨s, a, a, Or.inl ⟨h, rfl⟩⟩, rfl⟩
  · exact ⟨⟨s, a, a - q, Or.inr ⟨q, h, rfl⟩⟩, rfl⟩

theorem Lower.abs_lt_quarter {s a : ℝ} (h : Lower c s a) :
    |a| < 1 / 4 :=
  h.2.2.trans_le (min_le_left _ _)

theorem Lower.abs_lt_slope {s a : ℝ} (h : Lower c s a) :
    |a| < 1 / 4 - c / 3 + c * s :=
  h.2.2.trans_le (min_le_right _ _)

theorem Upper.abs_lt_eighth {s a q : ℝ} (h : Upper c g s a q) :
    |a - q| < 1 / 8 :=
  h.2.2.2.trans_le (min_le_left _ _)

theorem Upper.abs_lt_rising {s a q : ℝ} (h : Upper c g s a q) :
    |a - q| < c / 6 + c * (s - 1 / 2) :=
  h.2.2.2.trans_le ((min_le_right _ _).trans (min_le_left _ _))

theorem Upper.abs_lt_falling {s a q : ℝ} (h : Upper c g s a q) :
    |a - q| < c / 3 - c * (s - 1 / 2) :=
  h.2.2.2.trans_le ((min_le_right _ _).trans (min_le_right _ _))

theorem Upper.horizontal_interval {s a q : ℝ} (h : Upper c g s a q) :
    0 < a ∧ a < 1 := by
  obtain ⟨hl, hu⟩ := abs_lt.mp h.abs_lt_eighth
  rcases h.2.2.1 with rfl | rfl <;> constructor <;> linarith only [hl, hu]

theorem Upper.arc_center {s a q : ℝ} (h : Upper c g s a q) :
    q = if a < 1 / 2 then 1 / 4 else 3 / 4 := by
  obtain ⟨hl, hu⟩ := abs_lt.mp h.abs_lt_eighth
  rcases h.2.2.1 with rfl | rfl
  · rw [if_pos (by linarith only [hu])]
  · rw [if_neg (by linarith only [hl])]

theorem Lift.vertical_interval (hg : 0 < g) (x : Lift c g) : 0 < x.s ∧ x.s < 5 / 6 := by
  rcases x.valid with ⟨h, _⟩ | ⟨q, h, _⟩
  · exact ⟨h.1, by linarith only [h.2.1]⟩
  · exact ⟨by linarith only [h.1, hg], by linarith only [h.2.1]⟩

theorem Lift.abs_a_lt_one (x : Lift c g) : |x.a| < 1 := by
  rcases x.valid with ⟨h, _⟩ | ⟨q, h, _⟩
  · linarith only [h.abs_lt_quarter]
  · exact abs_lt.mpr ⟨by linarith only [h.horizontal_interval.1], h.horizontal_interval.2⟩

theorem Lift.abs_u_lt_quarter (x : Lift c g) : |x.u| < 1 / 4 := by
  rcases x.valid with ⟨h, hu⟩ | ⟨q, h, hu⟩
  · rw [hu]
    exact h.abs_lt_quarter
  · rw [hu]
    linarith only [h.abs_lt_eighth]

private noncomputable def representative (b : ℝ) (x : UnitAddCircle) : ℝ :=
  (AddCircle.measurableEquivIoc 1 b x).val

private theorem representative_coe {b a : ℝ} (h : a ∈ Set.Ioc b (b + 1)) :
    representative b (a : UnitAddCircle) = a := by
  let x : Set.Ioc b (b + 1) := ⟨a, h⟩
  have hco : (AddCircle.measurableEquivIoc 1 b).symm x = (a : UnitAddCircle) := rfl
  rw [← hco]
  exact congrArg Subtype.val ((AddCircle.measurableEquivIoc 1 b).apply_symm_apply x)

private theorem measurable_representative (b : ℝ) : Measurable (representative b) :=
  measurable_subtype_coe.comp (AddCircle.measurableEquivIoc 1 b).measurable

noncomputable def verticalCoordinate (p : Torus2) : ℝ :=
  representative 0 p.1

noncomputable def horizontalCoordinate (p : Torus2) : ℝ :=
  if verticalCoordinate p ≤ 1 / 2 then representative (-1 / 2) p.2
  else representative 0 p.2

private noncomputable def selectedCenter (a : ℝ) : ℝ :=
  if a < 1 / 2 then 1 / 4 else 3 / 4

noncomputable def localCoordinate (p : Torus2) : ℝ :=
  if verticalCoordinate p ≤ 1 / 2 then horizontalCoordinate p
  else horizontalCoordinate p - selectedCenter (horizontalCoordinate p)

theorem measurable_verticalCoordinate : Measurable verticalCoordinate :=
  (measurable_representative 0).comp measurable_fst

theorem measurable_horizontalCoordinate : Measurable horizontalCoordinate := by
  exact Measurable.ite (measurableSet_le measurable_verticalCoordinate measurable_const)
    ((measurable_representative (-1 / 2)).comp measurable_snd)
    ((measurable_representative 0).comp measurable_snd)

private theorem measurable_selectedCenter : Measurable selectedCenter := by
  exact Measurable.ite (measurableSet_lt measurable_id measurable_const)
    measurable_const measurable_const

theorem measurable_localCoordinate : Measurable localCoordinate := by
  exact Measurable.ite (measurableSet_le measurable_verticalCoordinate measurable_const)
    measurable_horizontalCoordinate
    (measurable_horizontalCoordinate.sub
      (measurable_selectedCenter.comp measurable_horizontalCoordinate))

@[simp] theorem Lift.verticalCoordinate_toTorus (hg : 0 < g) (x : Lift c g) :
    verticalCoordinate x.toTorus = x.s := by
  change representative 0 (x.s : UnitAddCircle) = x.s
  exact representative_coe ⟨(x.vertical_interval hg).1,
    by linarith only [(x.vertical_interval hg).2]⟩

@[simp] theorem Lift.horizontalCoordinate_toTorus (hg : 0 < g) (x : Lift c g) :
    horizontalCoordinate x.toTorus = x.a := by
  unfold horizontalCoordinate
  rw [x.verticalCoordinate_toTorus hg]
  rcases x.valid with ⟨h, _⟩ | ⟨q, h, _⟩
  · rw [if_pos h.2.1]
    obtain ⟨hl, hu⟩ := abs_lt.mp h.abs_lt_quarter
    exact representative_coe ⟨by linarith only [hl], by linarith only [hu]⟩
  · rw [if_neg (by linarith only [h.1, hg])]
    exact representative_coe ⟨h.horizontal_interval.1,
      by linarith only [h.horizontal_interval.2]⟩

@[simp] theorem Lift.localCoordinate_toTorus (hg : 0 < g) (x : Lift c g) :
    localCoordinate x.toTorus = x.u := by
  unfold localCoordinate
  rw [x.verticalCoordinate_toTorus hg, x.horizontalCoordinate_toTorus hg]
  rcases x.valid with ⟨h, hu⟩ | ⟨q, h, hu⟩
  · rw [if_pos h.2.1, hu]
  · rw [if_neg (by linarith only [h.1, hg]), hu, selectedCenter, ← h.arc_center]

/-- The real lifts and their local horizontal coordinates are unique. -/
theorem Lift.toTorus_injective (hg : 0 < g) :
    Function.Injective (Lift.toTorus (c := c) (g := g)) := by
  intro x y h
  apply Lift.ext
  · simpa only [Lift.verticalCoordinate_toTorus hg] using congrArg verticalCoordinate h
  · simpa only [Lift.horizontalCoordinate_toTorus hg] using congrArg horizontalCoordinate h
  · simpa only [Lift.localCoordinate_toTorus hg] using congrArg localCoordinate h

/-- The selected lifts identify the real block exactly with its image in the torus. -/
noncomputable def liftEquiv (c g : ℝ) (hg : 0 < g) : Lift c g ≃ ↥(block c g) :=
  Equiv.ofBijective (fun x => ⟨x.toTorus, x.toTorus_mem⟩)
    ⟨fun _ _ h => Lift.toTorus_injective hg (congrArg Subtype.val h), fun p => by
      obtain ⟨x, hx⟩ := exists_lift p.property
      exact ⟨x, Subtype.ext hx⟩⟩

noncomputable def blockPotential (g : ℝ) (p : Torus2) : ℝ :=
  Erdos142TorusHinge.potential g (verticalCoordinate p) (localCoordinate p)

theorem measurable_blockPotential (g : ℝ) : Measurable (blockPotential g) := by
  unfold blockPotential Erdos142TorusHinge.potential Erdos142TorusHinge.hinge
  have hs := measurable_verticalCoordinate
  have hu := measurable_localCoordinate
  fun_prop

@[simp] theorem Lift.blockPotential_toTorus (hg : 0 < g) (x : Lift c g) :
    blockPotential g x.toTorus = Erdos142TorusHinge.potential g x.s x.u := by
  unfold blockPotential
  rw [x.verticalCoordinate_toTorus hg, x.localCoordinate_toTorus hg]

theorem Lift.potential_bounds (hg : 0 < g) (hg1 : g ≤ 1) (x : Lift c g) :
    0 ≤ Erdos142TorusHinge.potential g x.s x.u ∧
      Erdos142TorusHinge.potential g x.s x.u ≤ 21 / g := by
  have hs := x.vertical_interval hg
  have hu := abs_lt.mp x.abs_u_lt_quarter
  have hsq : x.s ^ 2 ≤ 1 := by
    have h := (sq_le_sq₀ hs.1.le zero_le_one).2 (show x.s ≤ 1 by linarith only [hs.2])
    simpa only [one_pow] using h
  have husq : x.u ^ 2 ≤ 1 / 16 := by
    nlinarith only [mul_nonneg (show 0 ≤ 1 / 4 - x.u by linarith only [hu.2])
      (show 0 ≤ 1 / 4 + x.u by linarith only [hu.1])]
  have hh : 0 ≤ Erdos142TorusHinge.hinge g x.s ∧ Erdos142TorusHinge.hinge g x.s ≤ 1 := by
    unfold Erdos142TorusHinge.hinge
    refine ⟨le_max_left _ _, max_le zero_le_one ?_⟩
    linarith only [hs.2, hg]
  have hlinear : 8 * x.s ≤ 8 := by linarith only [hs.2]
  have hterm : (10 / g) * Erdos142TorusHinge.hinge g x.s ≤ 10 / g := by
    simpa only [mul_one] using mul_le_mul_of_nonneg_left hh.2 (show 0 ≤ 10 / g by positivity)
  have hscale : 11 ≤ 11 / g := (le_div_iff₀ hg).2 (by linarith only [hg1])
  unfold Erdos142TorusHinge.potential
  constructor
  · have hs0 := hs.1
    have hh0 := hh.1
    positivity
  · have hsum : 11 / g + 10 / g = 21 / g := by
      rw [← add_div]
      norm_num
    linarith only [hsq, husq, hlinear, hterm, hscale, hsum]

theorem blockPotential_bounds (hg : 0 < g) (hg1 : g ≤ 1) {p : Torus2}
    (hp : p ∈ block c g) : 0 ≤ blockPotential g p ∧ blockPotential g p ≤ 21 / g := by
  obtain ⟨x, rfl⟩ := exists_lift hp
  simpa only [Lift.blockPotential_toTorus hg] using x.potential_bounds hg hg1

private theorem coe_eq_iff_integer_difference (x y : ℝ) :
    (x : UnitAddCircle) = (y : UnitAddCircle) ↔ ∃ j : ℤ, x - y = (j : ℝ) := by
  rw [← sub_eq_zero, ← AddCircle.coe_sub, AddCircle.coe_eq_zero_iff]
  simp [zsmul_eq_mul, eq_comm]

private theorem coe_midpoint_iff_integer (x y z : ℝ) :
    (x : UnitAddCircle) + (z : UnitAddCircle) = 2 • (y : UnitAddCircle) ↔
      ∃ j : ℤ, x + z - 2 * y = (j : ℝ) := by
  rw [two_nsmul, ← AddCircle.coe_add (1 : ℝ) y y,
    ← AddCircle.coe_add (1 : ℝ) x z, ← two_mul]
  exact coe_eq_iff_integer_difference _ _

/-- The two modular midpoint equations expressed in the real lifts. -/
theorem Lift.midpoint_eq_int {x y z : Lift c g}
    (h : x.toTorus + z.toTorus = 2 • y.toTorus) :
    ∃ k j : ℤ, 2 * y.s - (x.s + z.s) = (k : ℝ) ∧
      x.a + z.a - 2 * y.a = (j : ℝ) := by
  have hs : (x.s : UnitAddCircle) + (z.s : UnitAddCircle) = 2 • (y.s : UnitAddCircle) :=
    congrArg Prod.fst h
  have ha : (x.a : UnitAddCircle) + (z.a : UnitAddCircle) = 2 • (y.a : UnitAddCircle) :=
    congrArg Prod.snd h
  obtain ⟨k, hk⟩ := (coe_midpoint_iff_integer _ _ _).mp hs
  obtain ⟨j, hj⟩ := (coe_midpoint_iff_integer _ _ _).mp ha
  refine ⟨-k, j, ?_, hj⟩
  push_cast
  linarith only [hk]

private theorem zero_of_small_integer {a : ℝ} {j : ℤ}
    (h : a = (j : ℝ)) (hl : -1 < a) (hu : a < 1) : a = 0 := by
  have hlj : (-1 : ℤ) < j := by
    exact_mod_cast (show (-1 : ℝ) < (j : ℝ) by linarith only [hl, h])
  have huj : j < (1 : ℤ) := by
    exact_mod_cast (show (j : ℝ) < 1 by linarith only [hu, h])
  have hj : j = 0 := by omega
  simpa only [hj, Int.cast_zero] using h

private theorem no_upward_lower_upper {x y z : Lift c g} {qy qz : ℝ} {j : ℤ}
    (hx : Lower c x.s x.a) (hy : Upper c g y.s y.a qy) (hz : Upper c g z.s z.a qz)
    (hv : 2 * y.s - (x.s + z.s) = 1)
    (ha : x.a + z.a - 2 * y.a = (j : ℝ)) : False := by
  exact Erdos142TorusHinge.no_upward_mixed
    hx.abs_lt_slope hz.abs_lt_rising hy.abs_lt_falling
    (by linarith only [hv]) hz.2.2.1 hy.2.2.1 (by linarith only [ha])

private theorem no_upward {x y z : Lift c g} {j : ℤ} (hg : 0 < g)
    (hv : 2 * y.s - (x.s + z.s) = 1)
    (ha : x.a + z.a - 2 * y.a = (j : ℝ)) : False := by
  rcases y.valid with ⟨hy, _⟩ | ⟨qy, hy, _⟩
  · linarith only [hv, hy.2.1, (x.vertical_interval hg).1, (z.vertical_interval hg).1]
  rcases x.valid with ⟨hx, _⟩ | ⟨qx, hx, _⟩ <;>
    rcases z.valid with ⟨hz, _⟩ | ⟨qz, hz, _⟩
  · exact Erdos142TorusHinge.no_upward_two_lower
      hx.abs_lt_slope hz.abs_lt_slope hy.abs_lt_falling
      (by linarith only [hv]) hy.2.2.1 (by linarith only [ha])
  · exact no_upward_lower_upper hx hy hz hv ha
  · exact no_upward_lower_upper hz hy hx (by linarith only [hv]) (by linarith only [ha])
  · linarith only [hv, hx.1, hz.1, hg, (y.vertical_interval hg).2]

private theorem lower_horizontal_midpoint {x y z : Lift c g} {j : ℤ}
    (hx : Lower c x.s x.a ∧ x.u = x.a) (hy : Lower c y.s y.a ∧ y.u = y.a)
    (hz : Lower c z.s z.a ∧ z.u = z.a)
    (ha : x.a + z.a - 2 * y.a = (j : ℝ)) :
    2 * y.u = x.u + z.u ∧ x.a - z.a = x.u - z.u := by
  obtain ⟨hxl, hxu⟩ := abs_lt.mp hx.1.abs_lt_quarter
  obtain ⟨hyl, hyu⟩ := abs_lt.mp hy.1.abs_lt_quarter
  obtain ⟨hzl, hzu⟩ := abs_lt.mp hz.1.abs_lt_quarter
  have hzero := zero_of_small_integer ha
    (by linarith only [hxl, hzl, hyu]) (by linarith only [hxu, hzu, hyl])
  rw [hx.2, hy.2, hz.2]
  exact ⟨by linarith only [hzero], rfl⟩

private theorem doubled_center_integer {q : ℝ} (hq : q = 1 / 4 ∨ q = 3 / 4) :
    ∃ j : ℤ, 2 * (q - 1 / 4) = (j : ℝ) := by
  rcases hq with rfl | rfl
  · exact ⟨0, by norm_num⟩
  · exact ⟨1, by norm_num⟩

private theorem upper_horizontal_midpoint {x y z : Lift c g} {qx qy qz : ℝ} {j : ℤ}
    (hx : Upper c g x.s x.a qx ∧ x.u = x.a - qx)
    (hy : Upper c g y.s y.a qy ∧ y.u = y.a - qy)
    (hz : Upper c g z.s z.a qz ∧ z.u = z.a - qz)
    (ha : x.a + z.a - 2 * y.a = (j : ℝ)) :
    2 * y.u = x.u + z.u ∧ x.a - z.a = x.u - z.u := by
  obtain ⟨ix, hix⟩ := doubled_center_integer hx.1.2.2.1
  obtain ⟨iy, hiy⟩ := doubled_center_integer hy.1.2.2.1
  obtain ⟨iz, hiz⟩ := doubled_center_integer hz.1.2.2.1
  have hdoubled : 2 * (x.u + z.u - 2 * y.u) = ((2 * j - ix - iz + 2 * iy : ℤ) : ℝ) := by
    push_cast
    linarith only [ha, hx.2, hy.2, hz.2, hix, hiy, hiz]
  obtain ⟨hxl, hxu⟩ := abs_lt.mp (show |x.u| < 1 / 8 by rw [hx.2]; exact hx.1.abs_lt_eighth)
  obtain ⟨hyl, hyu⟩ := abs_lt.mp (show |y.u| < 1 / 8 by rw [hy.2]; exact hy.1.abs_lt_eighth)
  obtain ⟨hzl, hzu⟩ := abs_lt.mp (show |z.u| < 1 / 8 by rw [hz.2]; exact hz.1.abs_lt_eighth)
  have hzero := zero_of_small_integer hdoubled
    (by linarith only [hxl, hzl, hyu]) (by linarith only [hxu, hzu, hyl])
  have hcenters : qx + qz - 2 * qy = (j : ℝ) := by
    linarith only [ha, hx.2, hy.2, hz.2, hzero]
  have heq : qx = qz := by
    rcases hx.1.2.2.1 with rfl | rfl <;> rcases hz.1.2.2.1 with rfl | rfl <;> try rfl
    all_goals
      rcases hy.1.2.2.1 with rfl | rfl
      all_goals
        have h := zero_of_small_integer hcenters (by norm_num) (by norm_num)
        norm_num at h
  constructor
  · linarith only [hzero]
  · linarith only [hx.2, hz.2, heq]

/-- The potential controls the squared endpoint displacement for every modular midpoint triple. -/
theorem Lift.potential_midpoint (hg : 0 < g) (x y z : Lift c g)
    (h : x.toTorus + z.toTorus = 2 • y.toTorus) :
    (x.s - z.s) ^ 2 + (x.a - z.a) ^ 2 ≤
      Erdos142TorusHinge.potential g x.s x.u + Erdos142TorusHinge.potential g z.s z.u -
        2 * Erdos142TorusHinge.potential g y.s y.u := by
  obtain ⟨k, j, hs, ha⟩ := Lift.midpoint_eq_int h
  have hx := x.vertical_interval hg
  have hy := y.vertical_interval hg
  have hz := z.vertical_interval hg
  have hvertical : 2 * y.s ≤ x.s + z.s := by
    by_contra! huv
    have hkpos : (0 : ℤ) < k := by
      exact_mod_cast (show (0 : ℝ) < (k : ℝ) by linarith only [hs, huv])
    have hklt : k < (2 : ℤ) := by
      exact_mod_cast (show (k : ℝ) < 2 by linarith only [hs, hx.1, hy.2, hz.1])
    have hk : k = 1 := by omega
    exact no_upward hg (by rw [hs, hk]; norm_num) ha
  apply Erdos142TorusHinge.potential_gap hg hx.1.le hy.1.le hz.1.le hvertical
    x.abs_a_lt_one z.abs_a_lt_one y.abs_u_lt_quarter
  by_cases heq : 2 * y.s = x.s + z.s
  · right
    refine ⟨heq, ?_⟩
    rcases x.valid with hx' | ⟨qx, hx'⟩ <;> rcases z.valid with hz' | ⟨qz, hz'⟩
    · right
      right
      rcases y.valid with hy' | ⟨qy, hy'⟩
      · exact lower_horizontal_midpoint hx' hy' hz' ha
      · linarith only [hx'.1.2.1, hz'.1.2.1, hy'.1.1, hg, heq]
    · exact Or.inl ⟨hx'.1.2.1, by linarith only [hz'.1.1]⟩
    · exact Or.inr (Or.inl ⟨hz'.1.2.1, by linarith only [hx'.1.1]⟩)
    · right
      right
      rcases y.valid with hy' | ⟨qy, hy'⟩
      · linarith only [hx'.1.1, hz'.1.1, hy'.1.2.1, hg, heq]
      · exact upper_horizontal_midpoint hx' hy' hz' ha
  · left
    have hkl : k < (0 : ℤ) := by
      have hv := lt_of_le_of_ne hvertical heq
      exact_mod_cast (show (k : ℝ) < 0 by linarith only [hs, hv])
    have hk' : (k : ℝ) ≤ -1 := by exact_mod_cast (show k ≤ (-1 : ℤ) by omega)
    linarith only [hs, hk']

/-- The same displacement bound expressed directly in the torus coordinates. -/
theorem blockPotential_midpoint (hg : 0 < g) {p q r : Torus2}
    (hp : p ∈ block c g) (hq : q ∈ block c g) (hr : r ∈ block c g)
    (h : p + r = 2 • q) :
    (verticalCoordinate p - verticalCoordinate r) ^ 2 +
        (horizontalCoordinate p - horizontalCoordinate r) ^ 2 ≤
      blockPotential g p + blockPotential g r - 2 * blockPotential g q := by
  obtain ⟨x, rfl⟩ := exists_lift hp
  obtain ⟨y, rfl⟩ := exists_lift hq
  obtain ⟨z, rfl⟩ := exists_lift hr
  simpa only [Lift.verticalCoordinate_toTorus hg, Lift.horizontalCoordinate_toTorus hg,
    Lift.blockPotential_toTorus hg] using x.potential_midpoint hg y z h

/-- The difference of the selected lifts projects to the difference in the torus. -/
theorem torusMap_coordinate_sub (hg : 0 < g) {p q : Torus2}
    (hp : p ∈ block c g) (hq : q ∈ block c g) :
    torusMap (verticalCoordinate p - verticalCoordinate q,
      horizontalCoordinate p - horizontalCoordinate q) = p - q := by
  obtain ⟨x, rfl⟩ := exists_lift hp
  obtain ⟨y, rfl⟩ := exists_lift hq
  rw [x.verticalCoordinate_toTorus hg, y.verticalCoordinate_toTorus hg,
    x.horizontalCoordinate_toTorus hg, y.horizontalCoordinate_toTorus hg]
  exact Prod.ext (AddCircle.coe_sub (1 : ℝ) x.s y.s) (AddCircle.coe_sub (1 : ℝ) x.a y.a)

/-- The optimizing slope for the block area. -/
noncomputable def optimalC : ℝ := Real.sqrt (3 / 8)

theorem optimalC_bounds : 1 / 2 < optimalC ∧ optimalC < 3 / 4 := by
  unfold optimalC
  constructor
  · exact (Real.lt_sqrt (by norm_num)).2 (by norm_num)
  · exact (Real.sqrt_lt' (by norm_num)).2 (by norm_num)

#print axioms Lift.toTorus_injective
#print axioms measurable_blockPotential
#print axioms blockPotential_bounds
#print axioms Lift.potential_midpoint
#print axioms blockPotential_midpoint
#print axioms torusMap_coordinate_sub

end Erdos142TorusBlock
end

section
open MeasureTheory Set
open scoped ENNReal

namespace Erdos142TorusBlock

private def strip (a b q : ℝ) (w : ℝ → ℝ) : Set (ℝ × ℝ) :=
  {p | p.1 ∈ Ioc a b ∧ p.2 ∈ Ioo (q - w p.1) (q + w p.1)}

private theorem measurableSet_strip (a b q : ℝ) {w : ℝ → ℝ} (hw : Continuous w) :
    MeasurableSet (strip a b q w) := by
  change MeasurableSet
    (Prod.fst ⁻¹' Ioc a b ∩
      ({p : ℝ × ℝ | q - w p.1 < p.2} ∩ {p : ℝ × ℝ | p.2 < q + w p.1}))
  have hl : MeasurableSet {p : ℝ × ℝ | q - w p.1 < p.2} :=
    measurableSet_lt (by fun_prop) measurable_snd
  have hu : MeasurableSet {p : ℝ × ℝ | p.2 < q + w p.1} :=
    measurableSet_lt measurable_snd (by fun_prop)
  exact (measurableSet_Ioc.preimage measurable_fst).inter (hl.inter hu)

private theorem strip_measureReal (a b q : ℝ) {w : ℝ → ℝ} (hab : a ≤ b)
    (hw : Continuous w) (hn : ∀ t ∈ Ioc a b, 0 ≤ w t) :
    volume.real (strip a b q w) = ∫ t in a..b, 2 * w t := by
  rw [measureReal_def]
  change (((volume : Measure ℝ).prod volume) (strip a b q w)).toReal = _
  rw [Measure.prod_apply (measurableSet_strip a b q hw)]
  have hsec (t : ℝ) :
      volume (Prod.mk t ⁻¹' strip a b q w) =
        (Ioc a b).indicator (fun t ↦ ENNReal.ofReal (2 * w t)) t := by
    by_cases ht : t ∈ Ioc a b
    · have hset : (Prod.mk t ⁻¹' strip a b q w) = Ioo (q - w t) (q + w t) := by
        ext x
        change (t ∈ Ioc a b ∧ x ∈ Ioo (q - w t) (q + w t)) ↔ _
        simp only [ht, true_and]
      rw [hset, indicator_of_mem ht, Real.volume_Ioo,
        show (q + w t) - (q - w t) = 2 * w t by ring]
    · have hset : (Prod.mk t ⁻¹' strip a b q w) = ∅ := by
        ext x
        change (t ∈ Ioc a b ∧ x ∈ Ioo (q - w t) (q + w t)) ↔ _
        simp [ht]
      simp [hset, ht]
  simp_rw [hsec]
  rw [lintegral_indicator measurableSet_Ioc]
  have hcont : Continuous (fun t ↦ 2 * w t) := continuous_const.mul hw
  have hint : IntegrableOn (fun t ↦ 2 * w t) (Ioc a b) :=
    (hcont.intervalIntegrable a b).1
  have hnn : ∀ᵐ t ∂(volume.restrict (Ioc a b)), 0 ≤ 2 * w t := by
    filter_upwards [ae_restrict_mem measurableSet_Ioc] with t ht
    exact mul_nonneg (by norm_num) (hn t ht)
  rw [← ofReal_integral_eq_lintegral_ofReal hint hnn, ENNReal.toReal_ofReal
    (integral_nonneg_of_ae hnn), intervalIntegral.integral_of_le hab]

private theorem integral_affine (a b d v : ℝ) :
    (∫ t in a..b, d + v * t) = (b - a) * d + v * ((b ^ 2 - a ^ 2) / 2) := by
  have hd : IntervalIntegrable (fun _ : ℝ ↦ d) volume a b :=
    continuous_const.intervalIntegrable a b
  have hv : IntervalIntegrable (fun t : ℝ ↦ v * t) volume a b :=
    (continuous_const.mul continuous_id).intervalIntegrable a b
  rw [intervalIntegral.integral_add hd hv, intervalIntegral.integral_const,
    intervalIntegral.integral_const_mul, integral_id, smul_eq_mul]

private theorem continuous_lowerWidth (c : ℝ) : Continuous (lowerWidth c) := by
  unfold lowerWidth
  fun_prop

private theorem continuous_upperWidth (c : ℝ) : Continuous (upperWidth c) := by
  unfold upperWidth
  fun_prop

private theorem lowerWidth_nonneg {c s : ℝ} (hc0 : 1 / 2 ≤ c) (hc1 : c ≤ 3 / 4)
    (hs : 0 ≤ s) : 0 ≤ lowerWidth c s := by
  unfold lowerWidth
  exact le_min (by norm_num) (by nlinarith [mul_nonneg (show 0 ≤ c by linarith) hs])

private theorem upperWidth_nonneg {c t : ℝ} (hc : 0 ≤ c) (ht0 : 0 ≤ t)
    (ht1 : t ≤ 1 / 3) : 0 ≤ upperWidth c t := by
  unfold upperWidth
  exact le_min (by norm_num) (le_min
    (by nlinarith [mul_nonneg hc ht0])
    (by nlinarith [mul_nonneg hc (show 0 ≤ 1 / 3 - t by linarith)]))

private theorem integral_lowerWidth {c : ℝ} (hc : 0 ≤ c) :
    (∫ s in (0 : ℝ)..(1 / 2), lowerWidth c s) = 1 / 8 - c / 18 := by
  have hi := continuous_lowerWidth c
  have hsplit := intervalIntegral.integral_add_adjacent_intervals
    (hi.intervalIntegrable (μ := volume) 0 (1 / 3)) (hi.intervalIntegrable (1 / 3) (1 / 2))
  rw [← hsplit]
  have hleft : (∫ s in (0 : ℝ)..(1 / 3), lowerWidth c s) =
      ∫ s in (0 : ℝ)..(1 / 3), (1 / 4 - c / 3) + c * s := by
    apply intervalIntegral.integral_congr
    intro s hs
    rw [uIcc_of_le (by norm_num : (0 : ℝ) ≤ 1 / 3)] at hs
    have hs' : s ≤ (1 / 3 : ℝ) := hs.2
    exact min_eq_right (by nlinarith [mul_nonneg hc (show 0 ≤ 1 / 3 - s by linarith)])
  have hright : (∫ s in (1 / 3 : ℝ)..(1 / 2), lowerWidth c s) =
      ∫ _ in (1 / 3 : ℝ)..(1 / 2), (1 / 4 : ℝ) := by
    apply intervalIntegral.integral_congr
    intro s hs
    rw [uIcc_of_le (by norm_num : (1 / 3 : ℝ) ≤ 1 / 2)] at hs
    have hs' : (1 / 3 : ℝ) ≤ s := hs.1
    exact min_eq_left (by nlinarith [mul_nonneg hc (show 0 ≤ s - 1 / 3 by linarith)])
  rw [hleft, hright, integral_affine, intervalIntegral.integral_const, smul_eq_mul]
  ring

private theorem integral_upperWidth {c : ℝ} (hc0 : 1 / 2 ≤ c) (hc1 : c ≤ 3 / 4) :
    (∫ t in (0 : ℝ)..(1 / 3), upperWidth c t) =
      1 / 24 - (1 / 8 - c / 6) ^ 2 / (2 * c) - 1 / (128 * c) := by
  have hc : 0 < c := by linarith
  let a : ℝ := (1 / 8 - c / 6) / c
  let b : ℝ := (c / 3 - 1 / 8) / c
  have ha : c * a = 1 / 8 - c / 6 := by
    dsimp [a]
    field_simp
  have hb : c * b = c / 3 - 1 / 8 := by
    dsimp [b]
    field_simp
  have ha0 : 0 ≤ a := by dsimp [a]; exact div_nonneg (by linarith) hc.le
  have hab : a ≤ b := by dsimp [a, b]; apply div_le_div_of_nonneg_right _ hc.le; linarith
  have hb1 : b ≤ 1 / 3 := by dsimp [b]; exact (div_le_iff₀ hc).2 (by linarith)
  have hi := continuous_upperWidth c
  have hsplit1 := intervalIntegral.integral_add_adjacent_intervals
    (hi.intervalIntegrable (μ := volume) 0 a) (hi.intervalIntegrable a b)
  have hsplit2 := intervalIntegral.integral_add_adjacent_intervals
    (hi.intervalIntegrable (μ := volume) 0 b) (hi.intervalIntegrable b (1 / 3))
  rw [← hsplit2, ← hsplit1]
  have hleft : (∫ t in (0 : ℝ)..a, upperWidth c t) = ∫ t in (0 : ℝ)..a, c / 6 + c * t := by
    apply intervalIntegral.integral_congr
    intro t ht
    rw [uIcc_of_le ha0] at ht
    have hta : t ≤ a := ht.2
    have hta' := mul_le_mul_of_nonneg_left hta hc.le
    have htb' := mul_le_mul_of_nonneg_left (hta.trans hab) hc.le
    unfold upperWidth
    rw [min_eq_left (show c / 6 + c * t ≤ c / 3 - c * t by linarith),
      min_eq_right (show c / 6 + c * t ≤ 1 / 8 by linarith)]
  have hmid : (∫ t in a..b, upperWidth c t) = ∫ _ in a..b, (1 / 8 : ℝ) := by
    apply intervalIntegral.integral_congr
    intro t ht
    rw [uIcc_of_le hab] at ht
    have hta' := mul_le_mul_of_nonneg_left ht.1 hc.le
    have htb' := mul_le_mul_of_nonneg_left ht.2 hc.le
    exact min_eq_left (le_min (by linarith) (by linarith))
  have hright : (∫ t in b..(1 / 3 : ℝ), upperWidth c t) =
      ∫ t in b..(1 / 3 : ℝ), c / 3 + (-c) * t := by
    apply intervalIntegral.integral_congr
    intro t ht
    rw [uIcc_of_le hb1] at ht
    have hbt : b ≤ t := ht.1
    have hta' := mul_le_mul_of_nonneg_left (hab.trans hbt) hc.le
    have htb' := mul_le_mul_of_nonneg_left hbt hc.le
    unfold upperWidth
    rw [min_eq_right (show c / 3 - c * t ≤ c / 6 + c * t by linarith),
      min_eq_right (show c / 3 - c * t ≤ 1 / 8 by linarith)]
    ring
  rw [hleft, hmid, hright, integral_affine, integral_affine, intervalIntegral.integral_const,
    smul_eq_mul]
  dsimp [a, b]
  field_simp
  ring

private theorem torusMap_injOn_box (a b : ℝ) :
    InjOn torusMap (Ioc a (a + 1) ×ˢ Ioc b (b + 1)) := by
  intro x hx y hy hxy
  apply Prod.ext
  · exact (AddCircle.coe_eq_coe_iff_of_mem_Ioc hx.1 hy.1).mp (congrArg Prod.fst hxy)
  · exact (AddCircle.coe_eq_coe_iff_of_mem_Ioc hx.2 hy.2).mp (congrArg Prod.snd hxy)

private theorem volume_torusMap_image (a b : ℝ) {S : Set (ℝ × ℝ)}
    (hs : MeasurableSet S) (hbox : S ⊆ Ioc a (a + 1) ×ˢ Ioc b (b + 1)) :
    MeasurableSet (torusMap '' S) ∧ volume.real (torusMap '' S) = volume.real S := by
  have hinj := torusMap_injOn_box a b
  have hcont : Continuous torusMap :=
    ((AddCircle.continuous_mk' 1).comp continuous_fst).prodMk
      ((AddCircle.continuous_mk' 1).comp continuous_snd)
  have himg := hs.image_of_continuousOn_injOn hcont.continuousOn (hinj.mono hbox)
  have hp := (AddCircle.measurePreserving_mk 1 a).prod (AddCircle.measurePreserving_mk 1 b)
  change MeasurePreserving torusMap
    (((volume : Measure ℝ).restrict (Ioc a (a + 1))).prod
      ((volume : Measure ℝ).restrict (Ioc b (b + 1)))) volume at hp
  rw [Measure.prod_restrict] at hp
  have hpre : torusMap ⁻¹' (torusMap '' S) ∩ (Ioc a (a + 1) ×ˢ Ioc b (b + 1)) = S := by
    ext x
    constructor
    · rintro ⟨⟨y, hy, hxy⟩, hx⟩
      exact hinj (hbox hy) hx hxy ▸ hy
    · intro hx
      exact ⟨⟨x, hx, rfl⟩, hbox hx⟩
  refine ⟨himg, ?_⟩
  have heq := hp.measure_preimage himg.nullMeasurableSet
  rw [Measure.restrict_apply (himg.preimage hcont.measurable), hpre] at heq
  exact congrArg ENNReal.toReal heq.symm

private def lowerStrip (c : ℝ) : Set (ℝ × ℝ) :=
  strip 0 (1 / 2) 0 (lowerWidth c)

private def upperStrip (c g q : ℝ) : Set (ℝ × ℝ) :=
  strip (1 / 2 + g) (5 / 6) q (fun s ↦ upperWidth c (s - 1 / 2))

private theorem mem_lowerStrip {c : ℝ} {p : ℝ × ℝ} :
    p ∈ lowerStrip c ↔ Lower c p.1 p.2 := by
  simp only [lowerStrip, strip, Lower, mem_ofPred_eq, mem_Ioc, mem_Ioo, zero_sub,
    zero_add, abs_lt]
  tauto

private theorem mem_upperStrip {c g q : ℝ} {p : ℝ × ℝ}
    (hq : q = 1 / 4 ∨ q = 3 / 4) :
    p ∈ upperStrip c g q ↔ Upper c g p.1 p.2 q := by
  change (p.1 ∈ Ioc (1 / 2 + g) (5 / 6) ∧
      p.2 ∈ Ioo (q - upperWidth c (p.1 - 1 / 2)) (q + upperWidth c (p.1 - 1 / 2))) ↔ _
  constructor
  · rintro ⟨⟨hmin, hmax⟩, hlat⟩
    have hlt := hlat.1
    have hgt := hlat.2
    have hpos : 0 < upperWidth c (p.1 - 1 / 2) := by linarith
    have hmax' : p.1 < 5 / 6 := by
      rcases hmax.lt_or_eq with h | h
      · exact h
      · rw [h] at hpos
        have hminW := (min_le_right (1 / 8 : ℝ)
          (min (c / 6 + c * (5 / 6 - 1 / 2)) (c / 3 - c * (5 / 6 - 1 / 2)))).trans
          (min_le_right _ _)
        have hminW' : upperWidth c (5 / 6 - 1 / 2) ≤ 0 := by
          unfold upperWidth
          exact hminW.trans (by ring_nf; rfl)
        exact (not_lt_of_ge hminW' hpos).elim
    exact ⟨by linarith, by linarith, hq, abs_lt.mpr ⟨by linarith, by linarith⟩⟩
  · intro h
    have hlat := abs_lt.mp h.2.2.2
    exact ⟨⟨by linarith [h.1], by linarith [h.2.1]⟩, ⟨by linarith, by linarith⟩⟩

private theorem lowerStrip_box (c : ℝ) :
    lowerStrip c ⊆ Ioc 0 (0 + 1) ×ˢ Ioc (-1 / 2) (-1 / 2 + 1) := by
  intro p hp
  have h := mem_lowerStrip.mp hp
  have hlat := abs_lt.mp h.abs_lt_quarter
  exact ⟨⟨h.1, by linarith [h.2.1]⟩, ⟨by linarith, by linarith⟩⟩

private theorem upperStrip_box {c g q : ℝ} (hg : 0 ≤ g) (hq : q = 1 / 4 ∨ q = 3 / 4) :
    upperStrip c g q ⊆ Ioc 0 (0 + 1) ×ˢ Ioc 0 (0 + 1) := by
  intro p hp
  have h := (mem_upperStrip hq).mp hp
  exact ⟨⟨by linarith [h.1], by linarith [h.2.1]⟩,
    ⟨h.horizontal_interval.1, by linarith [h.horizontal_interval.2]⟩⟩

private theorem volume_lowerStrip_image (c : ℝ) (hc0 : 1 / 2 ≤ c) (hc1 : c ≤ 3 / 4) :
    MeasurableSet (torusMap '' lowerStrip c) ∧
      volume.real (torusMap '' lowerStrip c) = 1 / 4 - c / 9 := by
  have hw := continuous_lowerWidth c
  have h := volume_torusMap_image 0 (-1 / 2) (measurableSet_strip 0 (1 / 2) 0 hw)
    (lowerStrip_box c)
  refine ⟨h.1, h.2.trans ?_⟩
  rw [strip_measureReal 0 (1 / 2) 0 (by norm_num) hw
    (fun _ ht ↦ lowerWidth_nonneg hc0 hc1 ht.1.le),
    intervalIntegral.integral_const_mul, integral_lowerWidth (by linarith : 0 ≤ c)]
  ring

private theorem volume_upperStrip_image {c g q : ℝ} (hc : 0 ≤ c) (hg : 0 ≤ g) (hg' : g ≤ 1 / 3)
    (hq : q = 1 / 4 ∨ q = 3 / 4) :
    MeasurableSet (torusMap '' upperStrip c g q) ∧
      volume.real (torusMap '' upperStrip c g q) = 2 * ∫ t in g..(1 / 3), upperWidth c t := by
  have hw : Continuous (fun s : ℝ ↦ upperWidth c (s - 1 / 2)) :=
    (continuous_upperWidth c).comp (continuous_id.sub continuous_const)
  have h := volume_torusMap_image 0 0 (measurableSet_strip (1 / 2 + g) (5 / 6) q hw)
    (upperStrip_box hg hq)
  refine ⟨h.1, h.2.trans ?_⟩
  rw [strip_measureReal (1 / 2 + g) (5 / 6) q (by linarith) hw
    (fun _ ht ↦ upperWidth_nonneg hc (by linarith [ht.1]) (by linarith [ht.2])),
    intervalIntegral.integral_const_mul]
  rw [intervalIntegral.integral_comp_sub_right (f := upperWidth c) (1 / 2)]
  congr 2 <;> ring

private theorem disjoint_lower_upper_image {c g q : ℝ} (hg : 0 ≤ g)
    (hq : q = 1 / 4 ∨ q = 3 / 4) :
    Disjoint (torusMap '' lowerStrip c) (torusMap '' upperStrip c g q) := by
  rw [Set.disjoint_left]
  rintro p ⟨x, hx, hxp⟩ ⟨y, hy, hyp⟩
  have hsx := (lowerStrip_box c hx).1
  have hsy := (upperStrip_box hg hq hy).1
  have he : x.1 = y.1 :=
    (AddCircle.coe_eq_coe_iff_of_mem_Ioc hsx hsy).mp
      (congrArg Prod.fst (hxp.trans hyp.symm))
  have hl := mem_lowerStrip.mp hx
  have hu := (mem_upperStrip hq).mp hy
  linarith [hl.2.1, hu.1]

private theorem disjoint_upper_images (c g : ℝ) (hg : 0 ≤ g) :
    Disjoint (torusMap '' upperStrip c g (1 / 4)) (torusMap '' upperStrip c g (3 / 4)) := by
  rw [Set.disjoint_left]
  rintro p ⟨x, hx, hxp⟩ ⟨y, hy, hyp⟩
  have h₁ := upperStrip_box hg (Or.inl rfl) hx
  have h₂ := upperStrip_box hg (Or.inr rfl) hy
  have he := torusMap_injOn_box 0 0 h₁ h₂ (hxp.trans hyp.symm)
  subst y
  have hx' := abs_lt.mp ((mem_upperStrip (Or.inl rfl)).mp hx).abs_lt_eighth
  have hy' := abs_lt.mp ((mem_upperStrip (Or.inr rfl)).mp hy).abs_lt_eighth
  linarith [hx'.2, hy'.1]

private theorem block_eq_strip_images (c g : ℝ) : block c g =
    (torusMap '' lowerStrip c ∪ torusMap '' upperStrip c g (1 / 4)) ∪
      torusMap '' upperStrip c g (3 / 4) := by
  have h : liftRegion c g = (lowerStrip c ∪ upperStrip c g (1 / 4)) ∪
      upperStrip c g (3 / 4) := by
    ext p
    change (Lower c p.1 p.2 ∨ ∃ q, Upper c g p.1 p.2 q) ↔ _
    simp only [mem_union, mem_lowerStrip, mem_upperStrip (Or.inl rfl : (1 / 4 : ℝ) = 1 / 4 ∨ _),
      mem_upperStrip (Or.inr rfl : (3 / 4 : ℝ) = 1 / 4 ∨ _)]
    constructor
    · rintro (hl | ⟨q, hq⟩)
      · exact Or.inl (Or.inl hl)
      · rcases hq.2.2.1 with rfl | rfl
        · exact Or.inl (Or.inr hq)
        · exact Or.inr hq
    · rintro ((hl | hu) | hu)
      · exact Or.inl hl
      · exact Or.inr ⟨_, hu⟩
      · exact Or.inr ⟨_, hu⟩
  rw [block, h, image_union, image_union]

/-- The torus block is measurable whenever its gap is nonnegative. -/
theorem measurable_block (c g : ℝ) (hg : 0 ≤ g) : MeasurableSet (block c g) := by
  have hL := volume_torusMap_image 0 (-1 / 2)
    (measurableSet_strip 0 (1 / 2) 0 (continuous_lowerWidth c)) (lowerStrip_box c)
  have hw : Continuous (fun s : ℝ ↦ upperWidth c (s - 1 / 2)) :=
    (continuous_upperWidth c).comp (continuous_id.sub continuous_const)
  have hU (q : ℝ) (hq : q = 1 / 4 ∨ q = 3 / 4) :=
    volume_torusMap_image 0 0 (measurableSet_strip (1 / 2 + g) (5 / 6) q hw)
      (upperStrip_box hg hq)
  rw [block_eq_strip_images]
  exact (hL.1.union (hU _ (Or.inl rfl)).1).union (hU _ (Or.inr rfl)).1

private theorem integral_upperWidth_gap {c g : ℝ} (hg : 0 ≤ g) :
    (∫ t in (0 : ℝ)..(1 / 3), upperWidth c t) - g / 8 ≤ ∫ t in g..(1 / 3), upperWidth c t := by
  have hi := continuous_upperWidth c
  have hsplit := intervalIntegral.integral_add_adjacent_intervals
    (hi.intervalIntegrable (μ := volume) 0 g) (hi.intervalIntegrable g (1 / 3))
  have hconst : Continuous (fun _ : ℝ ↦ (1 / 8 : ℝ)) := continuous_const
  have hmono := intervalIntegral.integral_mono_on hg (hi.intervalIntegrable (μ := volume) 0 g)
    (hconst.intervalIntegrable 0 g)
    (fun _ _ ↦ min_le_left _ _)
  rw [intervalIntegral.integral_const, smul_eq_mul] at hmono
  linarith

/-- Measure of the optimized block, including the loss from opening a variable gap. -/
theorem block_measureReal_lower (c g : ℝ) (hc0 : 1 / 2 ≤ c) (hc1 : c ≤ 3 / 4)
    (hg : 0 ≤ g) (hg' : g ≤ 1 / 3) :
    1 / 2 - c / 6 - 1 / (16 * c) - g / 2 ≤ volume.real (block c g) := by
  have hL := volume_lowerStrip_image c hc0 hc1
  have hc : 0 < c := by linarith
  have hU := volume_upperStrip_image hc.le hg hg' (Or.inl rfl)
  have hV := volume_upperStrip_image hc.le hg hg' (Or.inr rfl)
  rw [block_eq_strip_images,
    measureReal_union (disjoint_union_left.mpr
      ⟨disjoint_lower_upper_image hg (Or.inr rfl), disjoint_upper_images c g hg⟩) hV.1,
    measureReal_union (disjoint_lower_upper_image hg (Or.inl rfl)) hU.1,
    hL.2, hU.2, hV.2]
  have hgap := integral_upperWidth_gap (c := c) hg
  rw [integral_upperWidth hc0 hc1] at hgap
  have heq : 1 / 4 - c / 9 +
      4 * (1 / 24 - (1 / 8 - c / 6) ^ 2 / (2 * c) - 1 / (128 * c)) =
      1 / 2 - c / 6 - 1 / (16 * c) := by
    field_simp
    ring
  linarith

theorem block_measureReal_optimized (g : ℝ) (hg : 0 ≤ g) (hg' : g ≤ 1 / 3) :
    1 / 2 - 1 / (2 * Real.sqrt 6) - g / 2 ≤
      volume.real (block (Real.sqrt (3 / 8)) g) := by
  have h0 : 1 / 2 ≤ Real.sqrt (3 / 8) :=
    Real.le_sqrt (by norm_num) (by norm_num) |>.2 (by norm_num)
  have h1 : Real.sqrt (3 / 8) ≤ 3 / 4 :=
    (Real.sqrt_le_left (by norm_num)).2 (by norm_num)
  have hh := block_measureReal_lower _ g h0 h1 hg hg'
  have hs : Real.sqrt (3 / 8) = Real.sqrt 6 / 4 := by
    rw [show (3 / 8 : ℝ) = 6 / 16 by norm_num, Real.sqrt_div (by norm_num)]
    rw [show (16 : ℝ) = 4 ^ 2 by norm_num, Real.sqrt_sq (by norm_num : 0 ≤ (4 : ℝ))]
  rw [hs] at hh ⊢
  have hpos : 0 < Real.sqrt 6 := by positivity
  have hsq : (Real.sqrt 6) ^ 2 = 6 := Real.sq_sqrt (by norm_num)
  have heq : Real.sqrt 6 / 4 / 6 + 1 / (16 * (Real.sqrt 6 / 4)) =
      1 / (2 * Real.sqrt 6) := by
    field_simp
    nlinarith
  linarith

end Erdos142TorusBlock

#print axioms Erdos142TorusBlock.block_measureReal_optimized
end

section
/-! A Gaussian bound for the image of a Euclidean ball in the paired torus. -/

open MeasureTheory Set
open scoped BigOperators

namespace Erdos142TorusBall

abbrev Torus (m : ℕ) := Fin m → UnitAddCircle × UnitAddCircle

noncomputable def energy {m : ℕ} (w : Torus m) : ℝ :=
  ∑ i, (‖(w i).1‖ ^ 2 + ‖(w i).2‖ ^ 2)

def ball (m : ℕ) (Δ : ℝ) : Set (Torus m) := {w | energy w ≤ 2 * Δ}

private theorem continuous_energy (m : ℕ) : Continuous (energy (m := m)) := by
  unfold energy
  fun_prop

theorem measurableSet_ball (m : ℕ) (Δ : ℝ) : MeasurableSet (ball m Δ) :=
  (isClosed_le (continuous_energy m) continuous_const).measurableSet

theorem cast_mem_ball {m : ℕ} {Δ : ℝ} {x y : Fin m → ℝ}
    (h : (∑ i, ((x i) ^ 2 + (y i) ^ 2)) ≤ 2 * Δ) :
    (fun i => ((x i : UnitAddCircle), (y i : UnitAddCircle))) ∈ ball m Δ := by
  have hsq (t : ℝ) : ‖(t : UnitAddCircle)‖ ^ 2 ≤ t ^ 2 := by
    have ht : ‖(t : UnitAddCircle)‖ ≤ |t| := by
      simpa only [Real.norm_eq_abs] using
        (QuotientAddGroup.norm_mk_le_norm (S := AddSubgroup.zmultiples (1 : ℝ)) (m := t))
    rw [← sq_abs t]
    exact pow_le_pow_left₀ (norm_nonneg _) ht 2
  exact (Finset.sum_le_sum fun i _ => add_le_add (hsq (x i)) (hsq (y i))).trans h

private noncomputable def circleGaussian (b : ℝ) (z : UnitAddCircle) : ℝ :=
  Real.exp (-b * ‖z‖ ^ 2)

private theorem circleGaussian_integral_le {b : ℝ} (hb : 0 < b) :
    (∫ z : UnitAddCircle, circleGaussian b z) ≤ Real.sqrt (Real.pi / b) := by
  rw [← UnitAddCircle.integral_preimage (-1 / 2) (circleGaussian b)]
  have hchart : ∀ᵐ x : ℝ ∂volume.restrict (Ioc (-1 / 2 : ℝ) (-1 / 2 + 1)),
      circleGaussian b (x : UnitAddCircle) = Real.exp (-b * x ^ 2) := by
    filter_upwards [ae_restrict_mem measurableSet_Ioc] with x hx
    have hnorm : ‖(x : UnitAddCircle)‖ = |x| := by
      apply (AddCircle.norm_coe_eq_abs_iff (p := 1) (by norm_num)).2
      refine abs_le.2 ?_
      obtain ⟨hx₁, hx₂⟩ := hx
      norm_num at hx₁ hx₂ ⊢
      exact ⟨hx₁.le, hx₂⟩
    simp [circleGaussian, hnorm, sq_abs]
  rw [integral_congr_ae hchart, ← integral_gaussian b]
  exact integral_mono_measure Measure.restrict_le_self
    (Filter.Eventually.of_forall fun _ => Real.exp_nonneg _) (integrable_exp_neg_mul_sq hb)

private theorem torusGaussian_integral_le (m : ℕ) {b : ℝ} (hb : 0 < b) :
    (∫ w : Torus m, Real.exp (-b * energy w)) ≤ (Real.pi / b) ^ m := by
  have hfactor (w : Torus m) : Real.exp (-b * energy w) =
      ∏ i, (circleGaussian b (w i).1 * circleGaussian b (w i).2) := by
    simp only [energy, Finset.mul_sum, Real.exp_sum, mul_add, Real.exp_add, circleGaussian]
  simp_rw [hfactor]
  rw [integral_fintype_prod_volume_eq_pow (ι := Fin m)
    (fun z : UnitAddCircle × UnitAddCircle => circleGaussian b z.1 * circleGaussian b z.2)]
  have hpair : (∫ z : UnitAddCircle × UnitAddCircle,
      circleGaussian b z.1 * circleGaussian b z.2) =
      (∫ z : UnitAddCircle, circleGaussian b z) ^ 2 := by
    rw [Measure.volume_eq_prod]
    simpa only [pow_two] using (integral_prod_mul (μ := (volume : Measure UnitAddCircle))
      (ν := (volume : Measure UnitAddCircle)) (circleGaussian b) (circleGaussian b))
  rw [hpair, Fintype.card_fin]
  have hpos : 0 ≤ ∫ z : UnitAddCircle, circleGaussian b z :=
    integral_nonneg fun _ => Real.exp_nonneg _
  have hsq := pow_le_pow_left₀ hpos (circleGaussian_integral_le hb) 2
  rw [Real.sq_sqrt (by positivity : 0 ≤ Real.pi / b)] at hsq
  exact pow_le_pow_left₀ (sq_nonneg _) hsq m

theorem volume_ball_le {m : ℕ} (hm : 0 < m) {Δ : ℝ} (hΔ : 0 < Δ) :
    volume (ball m Δ) ≤ ENNReal.ofReal ((2 * Real.pi * Real.exp 1 * Δ / m) ^ m) := by
  let b : ℝ := (m : ℝ) / (2 * Δ)
  have hb : 0 < b := by dsimp [b]; positivity
  have hscale : b * (2 * Δ) = (m : ℝ) := by dsimp [b]; field_simp
  let f : Torus m → ℝ := fun w => Real.exp (-b * energy w)
  have hf : Continuous f := Real.continuous_exp.comp (continuous_const.mul (continuous_energy m))
  have hfi : Integrable f := hf.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace f)
  have hevent : {w | Real.exp (-b * (2 * Δ)) ≤ f w} = ball m Δ := by
    ext w
    change Real.exp (-b * (2 * Δ)) ≤ Real.exp (-b * energy w) ↔ energy w ≤ 2 * Δ
    rw [Real.exp_le_exp]
    constructor
    · intro h
      by_contra! h'
      exact (not_lt_of_ge h) (mul_lt_mul_of_neg_left h' (neg_neg_of_pos hb))
    · intro h
      exact mul_le_mul_of_nonpos_left h (neg_nonpos.mpr hb.le)
  have hmark := mul_meas_ge_le_integral_of_nonneg
    (Filter.Eventually.of_forall fun _ => Real.exp_nonneg _) hfi (Real.exp (-b * (2 * Δ)))
  rw [hevent, neg_mul, hscale] at hmark
  have hmoment : (∫ w, f w) ≤ (Real.pi / b) ^ m := torusGaussian_integral_le m hb
  have hreal : volume.real (ball m Δ) ≤ (2 * Real.pi * Real.exp 1 * Δ / m) ^ m := by
    calc
      volume.real (ball m Δ) =
          Real.exp (m : ℝ) * (Real.exp (-(m : ℝ)) * volume.real (ball m Δ)) := by
        rw [← mul_assoc, ← Real.exp_add, add_neg_cancel, Real.exp_zero, one_mul]
      _ ≤ Real.exp (m : ℝ) * (Real.pi / b) ^ m :=
        mul_le_mul_of_nonneg_left (hmark.trans hmoment) (Real.exp_nonneg _)
      _ = (2 * Real.pi * Real.exp 1 * Δ / m) ^ m := by
        have hexp : Real.exp (m : ℝ) = Real.exp 1 ^ m := by
          simpa only [mul_one] using Real.exp_nat_mul (1 : ℝ) m
        rw [hexp, ← mul_pow]
        congr 1
        dsimp [b]
        field_simp [ne_of_gt hΔ, Nat.cast_ne_zero.mpr (Nat.ne_of_gt hm)]
  simpa only [Measure.real, ENNReal.ofReal_toReal (measure_ne_top _ _)] using
    ENNReal.ofReal_le_ofReal hreal

end Erdos142TorusBall

#print axioms Erdos142TorusBall.cast_mem_ball
#print axioms Erdos142TorusBall.volume_ball_le
end

section
/-! Slope avoidance and translation averaging for the torus construction.
The statement uses the actual Mathlib extremal function. -/

open MeasureTheory Set
open scoped ENNReal

namespace Erdos142MeasureTransfer

variable {G : Type*} [AddCommGroup G] [MeasurableSpace G]

private theorem avoiding_slope (μ : Measure G) [IsProbabilityMeasure μ]
    (N : ℕ) {D : Set G} (hD : MeasurableSet D)
    (hsmul : ∀ d : ℕ, 0 < d → MeasurePreserving (fun x : G => d • x) μ μ)
    (hsmall : (N : ℝ≥0∞) * μ D < 1) :
    ∃ a : G, ∀ d : ℕ, 0 < d → d < N → d • a ∉ D := by
  let I := Finset.Ico 1 N
  let bad (d : ℕ) := (fun a : G => d • a) ⁻¹' D
  have hcount : I.card ≤ N := by simp [I]
  have hmeasure : μ (⋃ d ∈ I, bad d) < 1 := by
    calc
      μ (⋃ d ∈ I, bad d) ≤ ∑ d ∈ I, μ (bad d) := measure_biUnion_finset_le _ _
      _ = (I.card : ℝ≥0∞) * μ D := by
        rw [Finset.sum_congr rfl (fun d hd => (hsmul d
          (Finset.mem_Ico.mp hd).1).measure_preimage hD.nullMeasurableSet)]
        rw [Finset.sum_const, nsmul_eq_mul]
      _ < 1 := (mul_le_mul_of_nonneg_right (by exact_mod_cast hcount) bot_le).trans_lt hsmall
  by_contra! h
  have heq : (⋃ d ∈ I, bad d) = univ := by
    apply eq_univ_of_forall
    intro a
    obtain ⟨d, hd, hdN, had⟩ := h a
    exact mem_iUnion.mpr ⟨d, mem_iUnion.mpr ⟨Finset.mem_Ico.mpr ⟨hd, hdN⟩, had⟩⟩
  rw [heq, measure_univ] at hmeasure
  exact (lt_irrefl _ hmeasure)

private theorem large_translation (μ : Measure G) [IsProbabilityMeasure μ]
    (N : ℕ) (a : G) {S : Set G} (hS : MeasurableSet S)
    (htrans : ∀ z : G, MeasurePreserving (fun b : G => z + b) μ μ) :
    ∃ b : G, ∃ P : Finset ℕ,
      (∀ i, i ∈ P ↔ i < N ∧ i • a + b ∈ S) ∧
      (N : ℝ) * μ.real S ≤ (P.card : ℝ) := by
  classical
  let E (i : ℕ) := (fun b : G => i • a + b) ⁻¹' S
  let f (i : ℕ) : G → ℝ := (E i).indicator (1 : G → ℝ)
  have hm (i : ℕ) : MeasurableSet (E i) := (htrans (i • a)).measurable hS
  have hint (i : ℕ) : Integrable (f i) μ := (integrable_const 1).indicator (hm i)
  have hval (i : ℕ) : ∫ b, f i b ∂μ = μ.real S := by
    rw [show f i = (E i).indicator (1 : G → ℝ) from rfl, integral_indicator_one (hm i)]
    simp only [Measure.real, E, (htrans (i • a)).measure_preimage hS.nullMeasurableSet]
  obtain ⟨b, hb⟩ := exists_integral_le
    (integrable_finsetSum (Finset.range N) (fun i _ => hint i))
  rw [integral_finsetSum _ (fun i _ => hint i)] at hb
  simp only [hval, Finset.sum_const, Finset.card_range, nsmul_eq_mul] at hb
  let P := (Finset.range N).filter (fun i => b ∈ E i)
  refine ⟨b, P, fun _ => by simp [P, E], ?_⟩
  convert hb using 1
  simp only [P, f, Finset.card_filter, Nat.cast_sum, Set.indicator, Pi.one_apply, Nat.cast_ite,
    Nat.cast_zero, Nat.cast_one]

theorem roth_lower_of_small_differences (μ : Measure G) [IsProbabilityMeasure μ]
    (N : ℕ) {S D : Set G} (hS : MeasurableSet S) (hD : MeasurableSet D)
    (htrans : ∀ z : G, MeasurePreserving (fun b : G => z + b) μ μ)
    (hsmul : ∀ d : ℕ, 0 < d → MeasurePreserving (fun a : G => d • a) μ μ)
    (hsmall : (N : ℝ≥0∞) * μ D < 1)
    (hgap : ∀ x ∈ S, ∀ y ∈ S, ∀ z ∈ S, x + z = y + y → z - x ∈ D) :
    (N : ℝ) * μ.real S ≤ (rothNumberNat N : ℝ) := by
  obtain ⟨a, ha⟩ := avoiding_slope μ N hD hsmul hsmall
  obtain ⟨b, P, hP, hcard⟩ := large_translation μ N a hS htrans
  have havoid (x z : ℕ) (hxz : x < z) (hz : z < N) :
      (z • a + b) - (x • a + b) ∉ D := by
    have he : z • a = x • a + (z - x) • a := by
      calc
        z • a = (x + (z - x)) • a := congrArg (fun n : ℕ => n • a) (by omega)
        _ = _ := add_nsmul a x (z - x)
    have hdif : (z • a + b) - (x • a + b) = (z - x) • a := by rw [he]; abel
    rw [hdif]
    exact ha _ (by omega) (by omega)
  have hfree : ThreeAPFree (P : Set ℕ) := by
    apply threeAPFree_iff_eq_right.mpr
    intro x hx y hy z hz hAP
    have hx' := (hP x).mp hx
    have hy' := (hP y).mp hy
    have hz' := (hP z).mp hz
    have he : (x • a + b) + (z • a + b) = (y • a + b) + (y • a + b) := by
      calc
        _ = (x + z) • a + (b + b) := by rw [add_nsmul]; abel
        _ = _ := by rw [hAP, add_nsmul]; abel
    by_contra hn
    rcases lt_or_gt_of_ne hn with hlt | hgt
    · exact havoid x z hlt hz'.1 (hgap _ hx'.2 _ hy'.2 _ hz'.2 he)
    · exact havoid z x hgt hx'.1 (hgap _ hz'.2 _ hy'.2 _ hx'.2 (by simpa [add_comm] using he))
  have hle := ThreeAPFree.le_rothNumberNat P hfree (fun i hi => ((hP i).mp hi).1) rfl
  exact hcard.trans (by exact_mod_cast hle)

end Erdos142MeasureTransfer

#print axioms Erdos142MeasureTransfer.roth_lower_of_small_differences
end

section
/-! A shell selected by concentration for a sum of bounded coordinates. -/

open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace Erdos142Shell

variable {Ω : Type*} [MeasurableSpace Ω]

theorem interval_of_variance (μ : Measure Ω) [IsProbabilityMeasure μ]
    {X : Ω → ℝ} (hX : Measurable X) (hLp : MemLp X 2 μ)
    {R Δ : ℝ} (hR : 0 < R) (hΔ : 0 < Δ) (hΔR : Δ ≤ R)
    (hvar : variance X μ ≤ (21 * R) ^ 2) :
    ∃ t : ℝ, (3 * Δ) / (340 * R) ≤ μ.real (X ⁻¹' Ico t (t + Δ)) := by
  let c := ∫ x, X x ∂μ
  let lo := c - 42 * R
  let good := {x | |X x - c| < 42 * R}
  let k := ⌈84 * R / Δ⌉₊
  let shell (j : ℕ) := X ⁻¹' Ico (lo + j * Δ) (lo + j * Δ + Δ)
  have hcheb := meas_ge_le_variance_div_sq hLp (show 0 < 42 * R by positivity)
  have hdiv : variance X μ / (42 * R) ^ 2 ≤ 1 / 4 := by
    apply (div_le_iff₀ (by positivity)).2
    calc
      variance X μ ≤ (21 * R) ^ 2 := hvar
      _ = (1 / 4) * (42 * R) ^ 2 := by ring
  have hbad : μ.real goodᶜ ≤ 1 / 4 := by
    have hset : goodᶜ = {x | 42 * R ≤ |X x - c|} := by
      ext x
      simp [good]
    rw [hset]
    exact (ENNReal.toReal_le_of_le_ofReal (by norm_num)
      (hcheb.trans (ENNReal.ofReal_le_ofReal hdiv)))
  have hgood : (3 / 4 : ℝ) ≤ μ.real good := by
    have hXm : Measurable (fun x => |X x - c|) := by fun_prop
    have hm : MeasurableSet good := hXm measurableSet_Iio
    have h := measureReal_add_measureReal_compl (μ := μ) hm
    rw [show μ.real univ = 1 by simp [Measure.real]] at h
    linarith
  have hcover : good ⊆ ⋃ j ∈ Finset.range k, shell j := by
    intro x hx
    change |X x - c| < 42 * R at hx
    have ⟨hl, hr⟩ := abs_lt.mp hx
    have hlo : 0 ≤ X x - lo := by dsimp [lo]; linarith
    let q := (X x - lo) / Δ
    let j := ⌊q⌋₊
    have hq : 0 ≤ q := div_nonneg hlo hΔ.le
    have hqk : q < (k : ℝ) := by
      refine lt_of_lt_of_le ((div_lt_div_iff_of_pos_right hΔ).2 ?_) (Nat.le_ceil _)
      dsimp [lo]
      linarith
    have hj : j < k := (Nat.floor_lt hq).2 hqk
    have hleft : (j : ℝ) * Δ ≤ X x - lo := (le_div_iff₀ hΔ).1 (Nat.floor_le hq)
    have hright : X x - lo < ((j : ℝ) + 1) * Δ :=
      (div_lt_iff₀ hΔ).1 (Nat.lt_floor_add_one q)
    refine mem_iUnion.2 ⟨j, mem_iUnion.2 ⟨Finset.mem_range.2 hj, ?_⟩⟩
    change _ ≤ X x ∧ X x < _
    constructor
    · linarith
    · linarith only [hright, show ((j : ℝ) + 1) * Δ = j * Δ + Δ by ring]
  have hk : (k : ℝ) ≤ 85 * R / Δ := by
    calc
      (k : ℝ) ≤ 84 * R / Δ + 1 := (Nat.ceil_lt_add_one (by positivity)).le
      _ ≤ 85 * R / Δ := by
        apply (le_div_iff₀ hΔ).2
        rw [add_mul, div_mul_cancel₀ _ hΔ.ne']
        linarith
  by_contra! h
  have hsum : (3 / 4 : ℝ) ≤ ∑ j ∈ Finset.range k, μ.real (shell j) :=
    hgood.trans ((measureReal_mono hcover (measure_ne_top _ _)).trans
      (measureReal_biUnion_finset_le _ _))
  have hk0 : 0 < k := Nat.ceil_pos.2 (by positivity)
  have hstrict : (∑ j ∈ Finset.range k, μ.real (shell j)) <
      (k : ℝ) * (3 * Δ / (340 * R)) := by
    simpa using Finset.sum_lt_sum_of_nonempty (Finset.nonempty_range_iff.2 hk0.ne')
      (fun j _ => h (lo + j * Δ))
  have hn : 85 * R / Δ * (3 * Δ / (340 * R)) = 3 / 4 := by
    field_simp
    ring
  have := hsum.trans_lt (hstrict.trans_le
    (mul_le_mul_of_nonneg_right hk (by positivity)))
  linarith

theorem sum_shell {m : ℕ} {T : Set Ω} (ν : Measure Ω) [IsProbabilityMeasure ν]
    (hT : MeasurableSet T) (hmass : ν T = 1) {F : Ω → ℝ}
    (hF : Measurable F) {g Δ : ℝ} (hg : 0 < g) (hΔ : 0 < Δ)
    (hm : 0 < m) (hΔm : Δ ≤ Real.sqrt (m : ℝ) / g)
    (hF_bounds : ∀ x ∈ T, F x ∈ Icc 0 (21 / g)) :
    ∃ t : ℝ, 3 * Δ / (340 * (Real.sqrt (m : ℝ) / g)) ≤
      (Measure.pi (fun _ : Fin m => ν)).real
        ((univ.pi fun _ : Fin m => T) ∩
          ((fun x : Fin m → Ω => ∑ i, F (x i)) ⁻¹' Ico t (t + Δ))) := by
  let νm := Measure.pi (fun _ : Fin m => ν)
  let X (x : Fin m → Ω) := ∑ i, F (x i)
  have hFae : ∀ᵐ x ∂ν, F x ∈ Icc 0 (21 / g) := by
    have hTae : ∀ᵐ x ∂ν, x ∈ T := ae_iff.2 (by
      rw [show {x | x ∉ T} = Tᶜ from rfl, measure_compl hT (by simp), hmass,
        measure_univ, tsub_self])
    exact hTae.mono hF_bounds
  have hLp : MemLp F 2 ν := memLp_of_bounded hFae hF.aestronglyMeasurable 2
  have hXm : Measurable X := by fun_prop
  have hX_eq : X = ∑ i : Fin m, fun x : Fin m → Ω => F (x i) := by
    ext x
    simp [X, Finset.sum_apply]
  have hXLp : MemLp X 2 νm := by
    exact memLp_finsetSum (Finset.univ : Finset (Fin m)) fun i _ =>
      hLp.comp_measurePreserving (measurePreserving_eval (fun _ => ν) i)
  have hvar : variance X νm ≤ (21 * (Real.sqrt (m : ℝ) / g)) ^ 2 := by
    rw [hX_eq, variance_sum_pi (fun _ => hLp)]
    calc
      (∑ _ : Fin m, variance F ν) ≤ ∑ _ : Fin m, (21 / g) ^ 2 :=
        Finset.sum_le_sum fun _ _ =>
          (variance_le_sq_of_bounded hFae hF.aemeasurable).trans (by
            have h0 : 0 ≤ 21 / g := by positivity
            nlinarith)
      _ = (21 * (Real.sqrt (m : ℝ) / g)) ^ 2 := by
        simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
        rw [mul_pow, div_pow, div_pow, Real.sq_sqrt (by positivity)]
        ring
  obtain ⟨t, ht⟩ := interval_of_variance νm hXm hXLp (by positivity) hΔ hΔm hvar
  refine ⟨t, ?_⟩
  have hp : νm (univ.pi fun _ : Fin m => T)ᶜ = 0 := by
    have hTpi : MeasurableSet (univ.pi fun _ : Fin m => T) :=
      MeasurableSet.univ_pi fun _ => hT
    rw [measure_compl hTpi (by simp), Measure.pi_pi, measure_univ]
    simp [hmass]
  let W := X ⁻¹' Ico t (t + Δ)
  change _ ≤ νm.real ((univ.pi fun _ : Fin m => T) ∩ W)
  rw [Measure.real, inter_comm, measure_inter_conull hp]
  exact ht

theorem sum_shell_ambient {m : ℕ} {T : Set Ω} (μ : Measure Ω) [IsProbabilityMeasure μ]
    (hT : MeasurableSet T) (hTpos : 0 < μ.real T) {F : Ω → ℝ}
    (hF : Measurable F) {g Δ : ℝ} (hg : 0 < g) (hΔ : 0 < Δ)
    (hm : 0 < m) (hΔm : Δ ≤ Real.sqrt (m : ℝ) / g)
    (hF_bounds : ∀ x ∈ T, F x ∈ Icc 0 (21 / g)) :
    ∃ t : ℝ, (μ.real T) ^ m * (3 * Δ / (340 * (Real.sqrt (m : ℝ) / g))) ≤
      (Measure.pi (fun _ : Fin m => μ)).real
        ((univ.pi fun _ : Fin m => T) ∩
          ((fun x : Fin m → Ω => ∑ i, F (x i)) ⁻¹' Ico t (t + Δ))) := by
  let ν := (μ T)⁻¹ • μ.restrict T
  have hT0 : μ T ≠ 0 := (ENNReal.toReal_pos_iff.mp hTpos).1.ne'
  have hTtop : μ T ≠ ∞ := measure_ne_top _ _
  have hνT : ν T = 1 := by
    simp [ν, Measure.restrict_apply hT, ENNReal.inv_mul_cancel hT0 hTtop]
  have : IsProbabilityMeasure ν := ⟨by
    simp [ν, ENNReal.inv_mul_cancel hT0 hTtop]⟩
  let A := univ.pi fun _ : Fin m => T
  let μm := Measure.pi (fun _ : Fin m => μ)
  have hμν : μ.restrict T = μ T • ν := by
    rw [show μ T • ν = μ T • ((μ T)⁻¹ • μ.restrict T) from rfl, smul_smul,
      ENNReal.mul_inv_cancel hT0 hTtop, one_smul]
  have hproduct : μm.restrict A = (μ T) ^ m • Measure.pi (fun _ : Fin m => ν) := by
    change (Measure.pi _).restrict (univ.pi _) = _
    rw [Measure.restrict_pi_pi]
    apply Measure.pi_eq
    intro s _
    simp only [Measure.smul_apply, smul_eq_mul, Measure.pi_pi]
    simp_rw [hμν, Measure.smul_apply, smul_eq_mul]
    rw [Finset.prod_mul_distrib, Finset.prod_const, Finset.card_univ, Fintype.card_fin]
  obtain ⟨t, ht⟩ := sum_shell ν hT hνT hF hg hΔ hm hΔm hF_bounds
  let S := A ∩ ((fun x : Fin m → Ω => ∑ i, F (x i)) ⁻¹' Ico t (t + Δ))
  have hS : MeasurableSet S := (MeasurableSet.univ_pi fun _ => hT).inter
    ((show Measurable (fun x : Fin m → Ω => ∑ i, F (x i)) by fun_prop) measurableSet_Ico)
  refine ⟨t, ?_⟩
  change _ ≤ μm.real S
  change _ ≤ (Measure.pi (fun _ : Fin m => ν)).real S at ht
  have hSmeasure : μm S = (μm.restrict A) S := by
    rw [Measure.restrict_apply hS, inter_eq_left.2 inter_subset_left]
  simp only [Measure.real] at ht ⊢
  rw [hSmeasure, hproduct, Measure.smul_apply, smul_eq_mul,
    ENNReal.toReal_mul, ENNReal.toReal_pow]
  exact mul_le_mul_of_nonneg_left ht (by positivity)

end Erdos142Shell

#print axioms Erdos142Shell.sum_shell_ambient
end

section
/-! Applying the general integer transfer to a shell of the two-band torus block. -/

open MeasureTheory Set
open scoped ENNReal

namespace Erdos142ShellTransfer

open Erdos142TorusBlock

private theorem coe_verticalCoordinate (p : Torus2) :
    (verticalCoordinate p : UnitAddCircle) = p.1 :=
  (AddCircle.measurableEquivIoc (1 : ℝ) 0).symm_apply_apply p.1

private theorem coe_horizontalCoordinate (p : Torus2) :
    (horizontalCoordinate p : UnitAddCircle) = p.2 := by
  unfold horizontalCoordinate
  split
  · exact (AddCircle.measurableEquivIoc (1 : ℝ) (-1 / 2)).symm_apply_apply p.2
  · exact (AddCircle.measurableEquivIoc (1 : ℝ) 0).symm_apply_apply p.2

private theorem block_eq_coordinate_preimages {c g : ℝ} (hg : 0 < g) :
    block c g = {p | Lower c (verticalCoordinate p) (horizontalCoordinate p) ∨
      Upper c g (verticalCoordinate p) (horizontalCoordinate p) (1 / 4) ∨
      Upper c g (verticalCoordinate p) (horizontalCoordinate p) (3 / 4)} := by
  ext p
  simp only [mem_ofPred_eq]
  constructor
  · intro hp
    obtain ⟨x, rfl⟩ := exists_lift hp
    rw [x.verticalCoordinate_toTorus hg, x.horizontalCoordinate_toTorus hg]
    rcases x.valid with ⟨h, _⟩ | ⟨q, h, _⟩
    · exact Or.inl h
    · rcases h.2.2.1 with rfl | rfl
      · exact Or.inr (Or.inl h)
      · exact Or.inr (Or.inr h)
  · intro hp
    refine ⟨(verticalCoordinate p, horizontalCoordinate p), ?_, ?_⟩
    · rcases hp with h | h | h
      · exact Or.inl h
      · exact Or.inr ⟨_, h⟩
      · exact Or.inr ⟨_, h⟩
    · exact Prod.ext (coe_verticalCoordinate p) (coe_horizontalCoordinate p)

theorem measurableSet_block_of_pos_gap {c g : ℝ} (hg : 0 < g) :
    MeasurableSet (block c g) := by
  have hs := measurable_verticalCoordinate
  have ha := measurable_horizontalCoordinate
  have hL : MeasurableSet {p | Lower c (verticalCoordinate p) (horizontalCoordinate p)} := by
    have hw : Measurable (fun p => lowerWidth c (verticalCoordinate p)) := by
      unfold lowerWidth
      fun_prop
    exact (measurableSet_lt measurable_const hs).inter
      ((measurableSet_le hs measurable_const).inter
        (measurableSet_lt (by fun_prop) hw))
  have hU (q : ℝ) (hq : q = 1 / 4 ∨ q = 3 / 4) :
      MeasurableSet {p | Upper c g (verticalCoordinate p) (horizontalCoordinate p) q} := by
    have ht : Measurable (fun p => verticalCoordinate p - 1 / 2) := by fun_prop
    have hw : Measurable (fun p => upperWidth c (verticalCoordinate p - 1 / 2)) := by
      unfold upperWidth
      fun_prop
    have heq : {p | Upper c g (verticalCoordinate p) (horizontalCoordinate p) q} =
        {p | g < verticalCoordinate p - 1 / 2} ∩
          ({p | verticalCoordinate p - 1 / 2 < 1 / 3} ∩
            {p | |horizontalCoordinate p - q| < upperWidth c (verticalCoordinate p - 1 / 2)}) := by
      ext p
      simp only [mem_ofPred_eq, mem_inter_iff, Upper, hq, true_and]
    rw [heq]
    exact (measurableSet_lt measurable_const ht).inter
      ((measurableSet_lt ht measurable_const).inter
        (measurableSet_lt (by fun_prop) hw))
  rw [block_eq_coordinate_preimages hg]
  exact hL.union ((hU _ (Or.inl rfl)).union (hU _ (Or.inr rfl)))

theorem torus2_volume_isProbability : IsProbabilityMeasure (volume : Measure Torus2) := by
  let : IsProbabilityMeasure (volume : Measure UnitAddCircle) := ⟨UnitAddCircle.measure_univ⟩
  change IsProbabilityMeasure ((volume : Measure UnitAddCircle).prod volume)
  infer_instance

theorem piTorus_volume_isProbability (m : ℕ) :
    IsProbabilityMeasure (volume : Measure (Fin m → Torus2)) := by
  let : IsProbabilityMeasure (volume : Measure Torus2) := torus2_volume_isProbability
  change IsProbabilityMeasure (Measure.pi (fun _ : Fin m => (volume : Measure Torus2)))
  infer_instance

private theorem unitCircle_measurePreserving_nsmul (d : ℕ) (hd : 0 < d) :
    MeasurePreserving (fun a : UnitAddCircle => d • a) := by
  by_cases h : d = 1
  · subst d
    simp only [one_nsmul]
    exact MeasurePreserving.id (volume : Measure UnitAddCircle)
  · exact (AddCircle.ergodic_nsmul (T := (1 : ℝ)) (by omega : 1 < d)).toMeasurePreserving

theorem piTorus_measurePreserving_nsmul (m d : ℕ) (hd : 0 < d) :
    MeasurePreserving (fun a : Fin m → Torus2 => d • a) := by
  have h := unitCircle_measurePreserving_nsmul d hd
  have hp : MeasurePreserving (fun a : Torus2 => d • a) := h.prod h
  exact volume_preserving_pi (fun _ : Fin m => hp)

theorem piTorus_measurePreserving_add_left {m : ℕ} (z : Fin m → Torus2) :
    MeasurePreserving (fun a : Fin m → Torus2 => z + a) := by
  have hi (i : Fin m) : MeasurePreserving (fun a : Torus2 => z i + a) :=
    (measurePreserving_add_left (volume : Measure UnitAddCircle) (z i).1).prod
      (measurePreserving_add_left (volume : Measure UnitAddCircle) (z i).2)
  exact volume_preserving_pi hi

/-- The product block restricted to one half-open interval of the summed potential. -/
noncomputable def shell (m : ℕ) (c g Δ t : ℝ) : Set (Fin m → Torus2) :=
  (univ.pi fun _ : Fin m => block c g) ∩
    ((fun x : Fin m → Torus2 => ∑ i, blockPotential g (x i)) ⁻¹' Ico t (t + Δ))

theorem measurableSet_shell {m : ℕ} {c g Δ t : ℝ} (hg : 0 < g) :
    MeasurableSet (shell m c g Δ t) := by
  have hF := measurable_blockPotential g
  exact (MeasurableSet.univ_pi fun _ => measurableSet_block_of_pos_gap hg).inter
    ((show Measurable (fun x : Fin m → Torus2 => ∑ i, blockPotential g (x i))
      by fun_prop) measurableSet_Ico)

/-- The transfer depends on the difference set through its measure bound
and its containing images of displacements of squared norm at most twice the shell width. -/
theorem roth_lower_of_shell {m N : ℕ} {c g Δ t : ℝ}
    (hm : 0 < m) (hg : 0 < g) (hΔ : 0 < Δ)
    {D : Set (Fin m → Torus2)} (hD : MeasurableSet D)
    (hvolD : volume.real D ≤ (2 * Real.pi * Real.exp 1 * Δ / m) ^ m)
    (hcast : ∀ v : Fin m → ℝ × ℝ, (∑ i, ((v i).1 ^ 2 + (v i).2 ^ 2)) ≤ 2 * Δ →
      (fun i => torusMap (v i)) ∈ D)
    (hsmall : (N : ℝ) * (2 * Real.pi * Real.exp 1 * Δ / m) ^ m < 1) :
    (N : ℝ) * volume.real (shell m c g Δ t) ≤ (rothNumberNat N : ℝ) := by
  let : IsProbabilityMeasure (volume : Measure (Fin m → Torus2)) :=
    piTorus_volume_isProbability m
  let B : ℝ := (2 * Real.pi * Real.exp 1 * Δ / m) ^ m
  have hmR : 0 < (m : ℝ) := by exact_mod_cast hm
  have hB : 0 ≤ B := by dsimp [B]; positivity
  have hDle : volume D ≤ ENNReal.ofReal B := by
    simpa only [Measure.real, ENNReal.ofReal_toReal (measure_ne_top _ _)] using
      ENNReal.ofReal_le_ofReal hvolD
  have hsmall' : (N : ℝ≥0∞) * volume D < 1 := by
    calc
      _ ≤ (N : ℝ≥0∞) * ENNReal.ofReal B := mul_le_mul_of_nonneg_left hDle bot_le
      _ = ENNReal.ofReal ((N : ℝ) * B) := by
        rw [ENNReal.ofReal_mul' hB, ENNReal.ofReal_natCast]
      _ < 1 := by
        simpa only [ENNReal.ofReal_one] using
          (ENNReal.ofReal_lt_ofReal_iff (by norm_num : (0 : ℝ) < 1)).2 hsmall
  apply Erdos142MeasureTransfer.roth_lower_of_small_differences volume N
    (measurableSet_shell hg) hD piTorus_measurePreserving_add_left
    (piTorus_measurePreserving_nsmul m) hsmall'
  intro x hx y hy z hz hmid
  rw [shell, mem_inter_iff, mem_univ_pi, mem_preimage, mem_Ico] at hx hy hz
  let v (i : Fin m) : ℝ × ℝ :=
    (verticalCoordinate (z i) - verticalCoordinate (x i),
      horizontalCoordinate (z i) - horizontalCoordinate (x i))
  have hi (i : Fin m) : (v i).1 ^ 2 + (v i).2 ^ 2 ≤
      blockPotential g (z i) + blockPotential g (x i) - 2 * blockPotential g (y i) := by
    apply blockPotential_midpoint hg (hz.1 i) (hy.1 i) (hx.1 i)
    have h := congrArg (fun q : Fin m → Torus2 => q i) hmid
    rw [two_nsmul, add_comm (z i) (x i)]
    exact h
  have hsum : (∑ i, ((v i).1 ^ 2 + (v i).2 ^ 2)) ≤
      (∑ i, blockPotential g (z i)) + (∑ i, blockPotential g (x i)) -
        2 * (∑ i, blockPotential g (y i)) := by
    calc
      _ ≤ ∑ i, (blockPotential g (z i) + blockPotential g (x i) -
          2 * blockPotential g (y i)) := Finset.sum_le_sum (fun i _ => hi i)
      _ = _ := by simp only [Finset.sum_sub_distrib, Finset.sum_add_distrib, Finset.mul_sum]
  have hv : (∑ i, ((v i).1 ^ 2 + (v i).2 ^ 2)) ≤ 2 * Δ :=
    hsum.trans (by linarith only [hx.2.2, hy.2.1, hz.2.2])
  have heq : (fun i => torusMap (v i)) = z - x := by
    funext i
    exact torusMap_coordinate_sub hg (hz.1 i) (hx.1 i)
  exact heq ▸ hcast v hv

end Erdos142ShellTransfer

#print axioms Erdos142ShellTransfer.roth_lower_of_shell
end

section
namespace Erdos142Scalar

noncomputable def gap (m : ℕ) : ℝ := 1 / (m : ℝ)

noncomputable def width (N m : ℕ) : ℝ :=
  (m : ℝ) / (4 * Real.pi * Real.exp 1) * Real.exp (-Real.log (N : ℝ) / (m : ℝ))

theorem gap_pos {m : ℕ} (hm : 0 < m) : 0 < gap m := by
  unfold gap
  positivity

theorem gap_le_third {m : ℕ} (hm : 4 ≤ m) : gap m ≤ 1 / 3 := by
  have hm' : (4 : ℝ) ≤ m := by exact_mod_cast hm
  unfold gap
  apply (div_le_iff₀ (by linarith : 0 < (m : ℝ))).2
  linarith

theorem width_pos {N m : ℕ} (hm : 0 < m) : 0 < width N m := by
  unfold width
  positivity

theorem width_le_shellScale {N m : ℕ} (hN : 1 ≤ N) (hm : 4 ≤ m) :
    width N m ≤ Real.sqrt (m : ℝ) / gap m := by
  have hm' : (4 : ℝ) ≤ m := by exact_mod_cast hm
  have hN' : (1 : ℝ) ≤ N := by exact_mod_cast hN
  have hm0 : 0 < (m : ℝ) := by linarith
  have hlog : 0 ≤ Real.log (N : ℝ) := Real.log_nonneg hN'
  have hex : Real.exp (-Real.log (N : ℝ) / (m : ℝ)) ≤ 1 := by
    rw [← Real.exp_zero]
    exact Real.exp_le_exp.mpr (div_nonpos_of_nonpos_of_nonneg (by linarith) hm0.le)
  have he : 1 ≤ Real.exp 1 := by
    rw [← Real.exp_zero]
    exact Real.exp_le_exp.mpr (by norm_num)
  have hp : 1 ≤ 4 * Real.pi := by linarith [Real.pi_gt_three]
  have hden : 1 ≤ 4 * Real.pi * Real.exp 1 := by
    simpa using mul_le_mul hp he (by norm_num : 0 ≤ (1 : ℝ)) (by positivity : 0 ≤ 4 * Real.pi)
  have hdiv : (m : ℝ) / (4 * Real.pi * Real.exp 1) ≤ m := by
    apply (div_le_iff₀ (by positivity : 0 < 4 * Real.pi * Real.exp 1)).2
    simpa using mul_le_mul_of_nonneg_left hden hm0.le
  have hsqrt : 1 ≤ Real.sqrt (m : ℝ) := Real.le_sqrt_of_sq_le (by linarith)
  calc
    width N m ≤ (m : ℝ) / (4 * Real.pi * Real.exp 1) * 1 :=
      mul_le_mul_of_nonneg_left hex (by positivity)
    _ ≤ m := by simpa using hdiv
    _ ≤ Real.sqrt (m : ℝ) * m := by simpa using mul_le_mul_of_nonneg_right hsqrt hm0.le
    _ = Real.sqrt (m : ℝ) / gap m := by rw [gap, one_div, div_inv_eq_mul]

theorem bad_mass_lt_one {N m : ℕ} (hN : 1 ≤ N) (hm : 0 < m) :
    (N : ℝ) * (2 * Real.pi * Real.exp 1 * width N m / (m : ℝ)) ^ m < 1 := by
  have hm0 : 0 < (m : ℝ) := by exact_mod_cast hm
  have hN0 : 0 < (N : ℝ) := by exact_mod_cast Nat.zero_lt_of_lt hN
  have hr : 2 * Real.pi * Real.exp 1 * width N m / (m : ℝ) =
      (1 / 2) * Real.exp (-Real.log (N : ℝ) / (m : ℝ)) := by
    unfold width
    field_simp
    ring
  rw [hr, mul_pow, ← Real.exp_nat_mul]
  have hmul : (m : ℝ) * (-Real.log (N : ℝ) / (m : ℝ)) = -Real.log (N : ℝ) := by
    field_simp
  rw [hmul, Real.exp_neg, Real.exp_log hN0]
  have heq : (N : ℝ) * ((1 / 2 : ℝ) ^ m * (N : ℝ)⁻¹) = (1 / 2 : ℝ) ^ m := by
    field_simp
  rw [heq]
  exact pow_lt_one₀ (by norm_num) (by norm_num) hm.ne'

private theorem log_one_sub_lower {x : ℝ} (hx0 : 0 ≤ x) (hx1 : x ≤ 1 / 2) :
    -2 * x ≤ Real.log (1 - x) := by
  have hpos : 0 < 1 - x := by linarith
  refine le_trans ?_ (Real.one_sub_inv_le_log_of_pos hpos)
  have heq : 1 - (1 - x)⁻¹ = -x / (1 - x) := by
    field_simp
    ring
  rw [heq]
  apply (le_div_iff₀ hpos).2
  nlinarith [mul_nonneg hx0 (show 0 ≤ 1 - 2 * x by linarith)]

private theorem density_pow_lower {s : ℝ} (hs : 1 / 4 ≤ s) {m : ℕ} (hm : 4 ≤ m) :
    s ^ m * Real.exp (-1 / s) ≤ (s - gap m / 2) ^ m := by
  have hsp : 0 < s := by linarith
  have hm4 : (4 : ℝ) ≤ m := by exact_mod_cast hm
  have hm0 : 0 < (m : ℝ) := by linarith
  let x := gap m / (2 * s)
  have hx0 : 0 ≤ x := by dsimp [x, gap]; positivity
  have hx1 : x ≤ 1 / 2 := by
    dsimp [x, gap]
    apply (div_le_iff₀ (by positivity : 0 < 2 * s)).2
    apply (div_le_iff₀ hm0).2
    nlinarith [mul_nonneg (show 0 ≤ s - 1 / 4 by linarith)
      (show 0 ≤ (m : ℝ) - 4 by linarith)]
  have hxpos : 0 < 1 - x := by linarith
  have hbase : s - gap m / 2 = s * (1 - x) := by
    dsimp [x]
    field_simp
  have hlog := mul_le_mul_of_nonneg_left (log_one_sub_lower hx0 hx1) hm0.le
  have hmx : (m : ℝ) * (-2 * x) = -1 / s := by
    dsimp [x, gap]
    field_simp
  rw [hmx] at hlog
  have hpow := Real.exp_le_exp.2 hlog
  rw [Real.exp_nat_mul, Real.exp_log hxpos] at hpow
  rw [hbase, mul_pow]
  exact mul_le_mul_of_nonneg_left hpow (pow_nonneg hsp.le _)

theorem shell_lower {s : ℝ} (hs : 1 / 4 ≤ s) {N m : ℕ} (hm : 4 ≤ m) :
    (3 * Real.exp (-1 / s) / (1360 * Real.pi * Real.exp 1)) *
        (N : ℝ) * (1 / Real.sqrt (m : ℝ)) *
          Real.exp (-(Real.log (1 / s) * (m : ℝ) + Real.log (N : ℝ) / (m : ℝ))) ≤
      (N : ℝ) * (s - gap m / 2) ^ m *
        (3 * width N m / (340 * (Real.sqrt (m : ℝ) / gap m))) := by
  have hsp : 0 < s := by linarith
  have hm4 : (4 : ℝ) ≤ m := by exact_mod_cast hm
  have hm0 : 0 < (m : ℝ) := by linarith
  have hpow : Real.exp (-(Real.log (1 / s) * (m : ℝ))) = s ^ m := by
    rw [show -(Real.log (1 / s) * (m : ℝ)) = (m : ℝ) * Real.log s by
      rw [one_div, Real.log_inv]; ring, Real.exp_nat_mul, Real.exp_log hsp]
  calc
    _ = (N : ℝ) * (s ^ m * Real.exp (-1 / s)) *
        (3 * width N m / (340 * (Real.sqrt (m : ℝ) / gap m))) := by
      rw [show -(Real.log (1 / s) * (m : ℝ) + Real.log (N : ℝ) / (m : ℝ)) =
        -(Real.log (1 / s) * (m : ℝ)) + -Real.log (N : ℝ) / (m : ℝ) by ring,
        Real.exp_add, hpow, width, gap]
      field_simp
      ring
    _ ≤ _ := mul_le_mul_of_nonneg_right
      (mul_le_mul_of_nonneg_left (density_pow_lower hs hm) (by positivity)) (by
        unfold width gap
        positivity)

end Erdos142Scalar

#print axioms Erdos142Scalar.shell_lower
end

section
/-! The dimension optimization used after the parameterized torus estimate. -/

namespace Erdos142ParameterOptimization

theorem optimize_dimension {a L B R : ℝ} (ha : 0 < a) (hL : 16 * a ≤ L) (hB : 0 ≤ B)
    (hbound : ∀ m : ℕ, 4 ≤ m →
      B * (1 / Real.sqrt (m : ℝ)) * Real.exp (-(a * m + L / m)) ≤ R) :
    B * (Real.sqrt (Real.sqrt a) / (Real.sqrt 2 * Real.sqrt (Real.sqrt L))) *
      (Real.exp (-a) * Real.exp (-(2 * Real.sqrt a * Real.sqrt L))) ≤ R := by
  let x := Real.sqrt (L / a)
  let m := ⌈x⌉₊
  have hLpos : 0 < L := by linarith
  have hx4 : 4 ≤ x := by
    change (4 : ℝ) ≤ Real.sqrt (L / a)
    apply Real.le_sqrt_of_sq_le
    apply (le_div_iff₀ ha).2
    nlinarith only [hL]
  have hxpos : 0 < x := by linarith
  have hx_m : x ≤ (m : ℝ) := Nat.le_ceil x
  have hm_lt : (m : ℝ) < x + 1 := Nat.ceil_lt_add_one hxpos.le
  have hm4 : 4 ≤ m := by exact_mod_cast (hx4.trans hx_m)
  have hmpos : 0 < (m : ℝ) := hxpos.trans_le hx_m
  have hx_sq : x ^ 2 = L / a := Real.sq_sqrt (div_nonneg hLpos.le ha.le)
  have hL_eq : L = a * x ^ 2 := by
    rw [hx_sq]
    field_simp
  have hdiv : L / (m : ℝ) ≤ a * x := by
    apply (div_le_iff₀ hmpos).2
    rw [hL_eq]
    have hmul := mul_le_mul_of_nonneg_left hx_m (mul_nonneg ha.le hxpos.le)
    nlinarith only [hmul]
  have hsqrt : a * x = Real.sqrt a * Real.sqrt L := by
    change a * Real.sqrt (L / a) = Real.sqrt a * Real.sqrt L
    rw [Real.sqrt_div hLpos.le]
    have hsa : 0 < Real.sqrt a := Real.sqrt_pos.2 ha
    field_simp
    nlinarith only [Real.sq_sqrt ha.le]
  have hcost : a * (m : ℝ) + L / (m : ℝ) ≤ 2 * Real.sqrt a * Real.sqrt L + a := by
    have hmul := mul_le_mul_of_nonneg_left hm_lt.le ha.le
    linarith only [hdiv, hmul, hsqrt]
  have hexp : Real.exp (-a) * Real.exp (-(2 * Real.sqrt a * Real.sqrt L)) ≤
      Real.exp (-(a * (m : ℝ) + L / (m : ℝ))) := by
    rw [← Real.exp_add]
    apply Real.exp_le_exp.mpr
    linarith only [hcost]
  have hsqrt_x : Real.sqrt x = Real.sqrt (Real.sqrt L) / Real.sqrt (Real.sqrt a) := by
    change Real.sqrt (Real.sqrt (L / a)) = _
    rw [Real.sqrt_div hLpos.le, Real.sqrt_div (Real.sqrt_nonneg L)]
  have hmsqrt : Real.sqrt (m : ℝ) ≤ Real.sqrt 2 * Real.sqrt x := by
    rw [← Real.sqrt_mul (by norm_num : 0 ≤ (2 : ℝ))]
    exact Real.sqrt_le_sqrt (by linarith only [hm_lt, hx4])
  have hpref : Real.sqrt (Real.sqrt a) / (Real.sqrt 2 * Real.sqrt (Real.sqrt L)) ≤
      1 / Real.sqrt (m : ℝ) := by
    have hsa : 0 < Real.sqrt (Real.sqrt a) := by positivity
    apply (div_le_div_iff₀ (by positivity) (by positivity)).2
    have hm := mul_le_mul_of_nonneg_left hmsqrt hsa.le
    rw [hsqrt_x] at hm
    calc
      Real.sqrt (Real.sqrt a) * Real.sqrt (m : ℝ) ≤
          Real.sqrt (Real.sqrt a) * (Real.sqrt 2 *
            (Real.sqrt (Real.sqrt L) / Real.sqrt (Real.sqrt a))) := hm
      _ = 1 * (Real.sqrt 2 * Real.sqrt (Real.sqrt L)) := by field_simp
  calc
    _ ≤ B * (1 / Real.sqrt (m : ℝ)) * Real.exp (-(a * m + L / m)) := by
      gcongr
    _ ≤ R := hbound m hm4

noncomputable def sigma : ℝ := 1 / 2 - 1 / (2 * Real.sqrt 6)

theorem sigma_pos : 0 < sigma := by
  have hs : 1 < Real.sqrt (6 : ℝ) := (Real.lt_sqrt (by norm_num)).2 (by norm_num)
  unfold sigma
  have hdiv := (div_lt_iff₀ (by positivity : 0 < 2 * Real.sqrt (6 : ℝ))).2
    (show (1 : ℝ) < 1 / 2 * (2 * Real.sqrt 6) by linarith)
  linarith

theorem sigma_lt_one : sigma < 1 := by
  unfold sigma
  have h : (0 : ℝ) < 1 / (2 * Real.sqrt 6) := by positivity
  linarith

theorem sigma_ge_quarter : 1 / 4 ≤ sigma := by
  have hs : 2 ≤ Real.sqrt (6 : ℝ) := Real.le_sqrt_of_sq_le (by norm_num)
  have hdiv := (div_le_iff₀ (by positivity : 0 < 2 * Real.sqrt (6 : ℝ))).2
    (show (1 : ℝ) ≤ 1 / 4 * (2 * Real.sqrt 6) by linarith)
  unfold sigma
  linarith

/-- The constant in the lower bound, with fourth roots written as two square roots. -/
noncomputable def lowerConstant : ℝ :=
  3 * sigma * Real.sqrt (Real.sqrt (Real.log (1 / sigma))) * Real.exp (-1 / sigma) /
    (2720 * Real.sqrt 2 * Real.pi * Real.exp 1)

theorem lowerConstant_pos : 0 < lowerConstant := by
  have hσ := sigma_pos
  have ha : 0 < Real.log (1 / sigma) :=
    Real.log_pos ((lt_div_iff₀ hσ).2 (by simpa using sigma_lt_one))
  unfold lowerConstant
  positivity

theorem explicit_bound_of_dimensions (N : ℕ) (hN : (1 / sigma) ^ 16 ≤ (N : ℝ))
    (hbound : ∀ m : ℕ, 4 ≤ m →
      (3 * Real.exp (-1 / sigma) / (2720 * Real.pi * Real.exp 1) * (N : ℝ)) *
        (1 / Real.sqrt (m : ℝ)) * Real.exp
          (-(Real.log (1 / sigma) * (m : ℝ) + Real.log (N : ℝ) / (m : ℝ))) ≤
        (rothNumberNat N : ℝ)) :
    lowerConstant * ((N : ℝ) / Real.sqrt (Real.sqrt (Real.log (N : ℝ)))) *
      Real.exp (-(2 * Real.sqrt (Real.log (1 / sigma)) * Real.sqrt (Real.log (N : ℝ)))) ≤
      (rothNumberNat N : ℝ) := by
  have hσ := sigma_pos
  have hone : 1 < 1 / sigma := (lt_div_iff₀ hσ).2 (by simpa using sigma_lt_one)
  have ha : 0 < Real.log (1 / sigma) := Real.log_pos hone
  have hL : 16 * Real.log (1 / sigma) ≤ Real.log (N : ℝ) := by
    have h := Real.log_le_log (by positivity : 0 < (1 / sigma) ^ 16) hN
    simpa only [Real.log_pow, Nat.cast_ofNat] using h
  have hexp : Real.exp (-Real.log (1 / sigma)) = sigma := by
    rw [Real.exp_neg, Real.exp_log (by positivity), one_div, inv_inv]
  have h := optimize_dimension ha hL
    (by positivity : 0 ≤ 3 * Real.exp (-1 / sigma) / (2720 * Real.pi * Real.exp 1) * (N : ℝ))
    hbound
  rw [hexp] at h
  convert h using 1
  unfold lowerConstant
  ring

end Erdos142ParameterOptimization

#print axioms Erdos142ParameterOptimization.optimize_dimension
#print axioms Erdos142ParameterOptimization.explicit_bound_of_dimensions
end

section
/-!
# The extremal function on `[1, N]`

Mathlib's `rothNumberNat N` is defined using `Finset.range N`. These identities
give the same extremal function using the interval in Erdős Problem 142.
-/

namespace Erdos142

/-- Mathlib's Roth number equals the maximum over the interval `[1, N]`. -/
theorem rothNumberNat_eq_Icc (N : ℕ) :
    rothNumberNat N = addRothNumber (Finset.Icc 1 N) := by
  have hI : Finset.Icc 1 N = Finset.Ico 1 (N + 1) := by
    ext n
    simp only [Finset.mem_Icc, Finset.mem_Ico]
    omega
  rw [hI, addRothNumber_Ico, Nat.add_sub_cancel]

/-- The same identity in the supremum formulation for sets of feasible cardinalities. -/
theorem rothNumberNat_eq_sSup (N : ℕ) :
    rothNumberNat N = sSup {Finset.card S | (S) (_ : S ⊆ Finset.Icc 1 N)
      (_ : ThreeAPFree (S : Set ℕ))} := by
  let sizes : Set ℕ := {Finset.card S | (S) (_ : S ⊆ Finset.Icc 1 N)
      (_ : ThreeAPFree (S : Set ℕ))}
  change rothNumberNat N = sSup sizes
  rw [rothNumberNat_eq_Icc]
  have hle : ∀ k ∈ sizes, k ≤ addRothNumber (Finset.Icc 1 N) := by
    rintro _ ⟨S, hS, hfree, rfl⟩
    exact hfree.le_addRothNumber hS
  obtain ⟨S, hS, hcard, hfree⟩ := addRothNumber_spec (Finset.Icc 1 N)
  have hmem : addRothNumber (Finset.Icc 1 N) ∈ sizes :=
    ⟨S, hS, hfree, hcard⟩
  exact le_antisymm (le_csSup ⟨_, hle⟩ hmem) (csSup_le ⟨_, hmem⟩ hle)

end Erdos142

#print axioms Erdos142.rothNumberNat_eq_sSup
end

section
/-! The explicit three-term progression-free lower bound for Erdős #142. -/

open MeasureTheory Set
open scoped ENNReal
open Erdos142ParameterOptimization (sigma lowerConstant)
open Erdos142TorusBlock (Torus2 block blockPotential)

namespace Erdos142LowerBound

/-- The dimension-dependent lower bound before optimizing the dimension. -/
theorem lower_bound_in_dimension {N m : ℕ} (hN : 1 ≤ N) (hm : 4 ≤ m) :
    (3 * Real.exp (-1 / sigma) / (2720 * Real.pi * Real.exp 1) * (N : ℝ)) *
      (1 / Real.sqrt (m : ℝ)) *
        Real.exp (-(Real.log (1 / sigma) * (m : ℝ) + Real.log (N : ℝ) / (m : ℝ))) ≤
      (rothNumberNat N : ℝ) := by
  let g := Erdos142Scalar.gap m
  let Δ := Erdos142Scalar.width N m
  let c := Real.sqrt (3 / 8)
  let T := block c g
  have hm0 : 0 < m := by omega
  have hg : 0 < g := Erdos142Scalar.gap_pos hm0
  have hg' : g ≤ 1 / 3 := Erdos142Scalar.gap_le_third hm
  have hΔ : 0 < Δ := Erdos142Scalar.width_pos hm0
  have hΔm : Δ ≤ Real.sqrt (m : ℝ) / g := Erdos142Scalar.width_le_shellScale hN hm
  have hT : MeasurableSet T := Erdos142TorusBlock.measurable_block c g hg.le
  have hσg : 0 < sigma - g / 2 := by
    linarith [Erdos142ParameterOptimization.sigma_ge_quarter]
  have hareal : sigma - g / 2 ≤ (volume : Measure Torus2).real T :=
    Erdos142TorusBlock.block_measureReal_optimized g hg.le hg'
  have : IsProbabilityMeasure (volume : Measure Torus2) :=
    Erdos142ShellTransfer.torus2_volume_isProbability
  obtain ⟨t, ht⟩ := Erdos142Shell.sum_shell_ambient (m := m) volume hT
    (hσg.trans_le hareal) (Erdos142TorusBlock.measurable_blockPotential g) hg hΔ hm0 hΔm
    (fun _ hx => Erdos142TorusBlock.blockPotential_bounds hg (by linarith) hx)
  have hdim := Erdos142Scalar.shell_lower Erdos142ParameterOptimization.sigma_ge_quarter
    (N := N) hm
  have hweak :
      3 * Real.exp (-1 / sigma) / (2720 * Real.pi * Real.exp 1) ≤
        3 * Real.exp (-1 / sigma) / (1360 * Real.pi * Real.exp 1) := by
    gcongr
    norm_num
  calc
    _ ≤ (3 * Real.exp (-1 / sigma) / (1360 * Real.pi * Real.exp 1)) *
          (N : ℝ) * (1 / Real.sqrt (m : ℝ)) *
            Real.exp (-(Real.log (1 / sigma) * (m : ℝ) + Real.log (N : ℝ) / (m : ℝ))) := by
      gcongr
    _ ≤ (N : ℝ) * (sigma - g / 2) ^ m *
        (3 * Δ / (340 * (Real.sqrt (m : ℝ) / g))) := hdim
    _ ≤ (N : ℝ) * ((volume : Measure Torus2).real T ^ m *
        (3 * Δ / (340 * (Real.sqrt (m : ℝ) / g)))) := by
      rw [← mul_assoc]
      gcongr
    _ ≤ (N : ℝ) * (volume : Measure (Fin m → Torus2)).real
        ((univ.pi fun _ : Fin m => T) ∩
          ((fun x : Fin m → Torus2 => ∑ i, blockPotential g (x i)) ⁻¹' Ico t (t + Δ))) :=
      mul_le_mul_of_nonneg_left ht (by positivity)
    _ ≤ (rothNumberNat N : ℝ) :=
      Erdos142ShellTransfer.roth_lower_of_shell (t := t) hm0 hg hΔ
        (Erdos142TorusBall.measurableSet_ball m Δ)
        (ENNReal.toReal_le_of_le_ofReal (by positivity) (Erdos142TorusBall.volume_ball_le hm0 hΔ))
        (fun _ h => Erdos142TorusBall.cast_mem_ball h)
        (Erdos142Scalar.bad_mass_lt_one hN hm0)

/-- For each integer `N ≥ (1/σ)^16`, the claimed lower bound for `r₃(N)`. -/
theorem rothNumberNat_lower_bound (N : ℕ) (hN : (1 / sigma) ^ 16 ≤ (N : ℝ)) :
    lowerConstant * ((N : ℝ) / Real.sqrt (Real.sqrt (Real.log (N : ℝ)))) *
      Real.exp (-(2 * Real.sqrt (Real.log (1 / sigma)) * Real.sqrt (Real.log (N : ℝ)))) ≤
      (rothNumberNat N : ℝ) := by
  have hN1 : 1 ≤ N := by
    have hσ := Erdos142ParameterOptimization.sigma_pos
    have h : 1 ≤ 1 / sigma := (le_div_iff₀ hσ).2
      (by simpa using Erdos142ParameterOptimization.sigma_lt_one.le)
    exact_mod_cast ((one_le_pow₀ h : (1 : ℝ) ≤ (1 / sigma) ^ 16).trans hN)
  exact Erdos142ParameterOptimization.explicit_bound_of_dimensions N hN
    (fun _ hm => lower_bound_in_dimension hN1 hm)

/-- The explicit bound on the interval `{1, …, N}` used in Erdős #142. -/
theorem r3_lower_bound (N : ℕ) (hN : (1 / sigma) ^ 16 ≤ (N : ℝ)) :
    lowerConstant * ((N : ℝ) / Real.sqrt (Real.sqrt (Real.log (N : ℝ)))) *
      Real.exp (-(2 * Real.sqrt (Real.log (1 / sigma)) * Real.sqrt (Real.log (N : ℝ)))) ≤
      (addRothNumber (Finset.Icc 1 N) : ℝ) := by
  rw [← Erdos142.rothNumberNat_eq_Icc]
  exact rothNumberNat_lower_bound N hN

end Erdos142LowerBound

#print axioms Erdos142LowerBound.r3_lower_bound
end

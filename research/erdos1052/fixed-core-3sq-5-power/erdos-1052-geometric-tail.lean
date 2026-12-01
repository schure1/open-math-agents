import Mathlib.Analysis.Normed.Ring.InfiniteSum
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

namespace Erdos1052FixedCore

open Finset

/-- A reciprocal bound for a product of positive path corrections. -/
theorem path_correction_prod_le {K : Type*} [Field K] [LinearOrder K]
    [IsStrictOrderedRing K] {ι : Type*} (s : Finset ι) (x : ι → K)
    (hx : ∀ i ∈ s, 0 ≤ x i) (hs : (∑ i ∈ s, x i) < 1) :
    (∏ i ∈ s, (1 + x i)) ≤ 1 / (1 - ∑ i ∈ s, x i) := by
  classical
  apply (le_div_iff₀ (sub_pos.mpr hs)).2
  induction s using Finset.induction_on with
  | empty => simp
  | @insert i s hi ih =>
    rw [sum_insert hi, prod_insert hi] at *
    have ht : ∀ j ∈ s, 0 ≤ x j := fun j hj => hx j (mem_insert_of_mem hj)
    have hp : 0 ≤ ∏ j ∈ s, (1 + x j) :=
      prod_nonneg fun j hj => by linarith [ht j hj]
    have hn : 0 ≤ ∑ j ∈ s, x j := sum_nonneg ht
    have hxi : 0 ≤ x i := hx i (mem_insert_self _ _)
    have hs' : (∑ j ∈ s, x j) < 1 := by linarith
    have hstep : (1 + x i) * (1 - (x i + ∑ j ∈ s, x j)) ≤
        1 - ∑ j ∈ s, x j := by
      nlinarith [sq_nonneg (x i), mul_nonneg hxi hn]
    calc
      ((1 + x i) * ∏ j ∈ s, (1 + x j)) * (1 - (x i + ∑ j ∈ s, x j)) =
          (∏ j ∈ s, (1 + x j)) * ((1 + x i) * (1 - (x i + ∑ j ∈ s, x j))) := by ring
      _ ≤ (∏ j ∈ s, (1 + x j)) * (1 - ∑ j ∈ s, x j) :=
        mul_le_mul_of_nonneg_left hstep hp
      _ ≤ 1 := ih ht hs'

private theorem path_correction_prod_le_of_sum_le (s : Finset ι) (x : ι → ℝ) (B : ℝ)
    (hx : ∀ i ∈ s, 0 ≤ x i) (hB : B < 1) (hs : ∑ i ∈ s, x i ≤ B) :
    (∏ i ∈ s, (1 + x i)) ≤ 1 / (1 - B) := by
  have hsum : (∑ i ∈ s, x i) < 1 := hs.trans_lt hB
  exact (path_correction_prod_le s x hx hsum).trans
    (div_le_div_of_nonneg_left zero_le_one (sub_pos.mpr hB) (by linarith))

private abbrev Exponents := ℕ × ℕ

/-- Reciprocal of a possible uncharged leaf successor. -/
noncomputable def leafReciprocal (z : ℕ × ℕ) : ℝ := ((2 : ℝ) ^ z.1 * (5 : ℝ) ^ z.2)⁻¹

private noncomputable def gridWeight (z : Exponents) : ℝ :=
  (1 / 4 : ℝ) ^ z.1 * (1 / 25 : ℝ) ^ z.2

private theorem hasSum_quarter : HasSum (fun n : ℕ => (1 / 4 : ℝ) ^ n) (4 / 3) := by
  convert hasSum_geometric_of_lt_one (r := (1 / 4 : ℝ)) (by norm_num) (by norm_num) using 1
  norm_num

private theorem hasSum_gridWeight : HasSum gridWeight (4 / 3 * (25 / 24)) := by
  have h₁ := hasSum_quarter
  have h₂ : HasSum (fun n : ℕ => (1 / 25 : ℝ) ^ n) (25 / 24) := by
    convert hasSum_geometric_of_lt_one (r := (1 / 25 : ℝ)) (by norm_num) (by norm_num) using 1
    norm_num
  have hsum : Summable gridWeight := h₁.summable.mul_of_nonneg h₂.summable
    (fun n => by positivity) (fun n => by positivity)
  have heq := h₁.summable.tsum_mul_tsum h₂.summable hsum
  rw [h₁.tsum_eq, h₂.tsum_eq] at heq
  exact heq.symm ▸ hsum.hasSum

private def gridIndex (z : Exponents) : Exponents :=
  ((z.1 - 1) / 2, (z.2 - 1) / 2)

private theorem reciprocal_sum_block (s : Finset Exponents) (a b : ℕ)
    (hs : ∀ z ∈ s, z.1 = 2 * (gridIndex z).1 + a ∧ z.2 = 2 * (gridIndex z).2 + b) :
    ∑ z ∈ s, leafReciprocal z ≤ leafReciprocal (a, b) * (4 / 3 * (25 / 24)) := by
  classical
  have hj : ∀ z ∈ s, ∀ z' ∈ s, gridIndex z = gridIndex z' → z = z' := by
    intro z hz z' hz' heq
    apply Prod.ext
    · rw [(hs z hz).1, (hs z' hz').1, heq]
    · rw [(hs z hz).2, (hs z' hz').2, heq]
  have hweight : ∀ z ∈ s, leafReciprocal z =
      leafReciprocal (a, b) * gridWeight (gridIndex z) := by
    intro z hz
    simp only [leafReciprocal, gridWeight]
    set i := (gridIndex z).1
    set j := (gridIndex z).2
    have ht : z.1 = 2 * i + a := (hs z hz).1
    have hu : z.2 = 2 * j + b := (hs z hz).2
    rw [ht, hu]
    simp only [pow_add, pow_mul, show (2 : ℝ) ^ 2 = 4 by norm_num,
      show (5 : ℝ) ^ 2 = 25 by norm_num, mul_inv_rev, ← inv_pow, one_div]
    ring
  calc
    ∑ z ∈ s, leafReciprocal z = ∑ z ∈ s, leafReciprocal (a, b) * gridWeight (gridIndex z) :=
      sum_congr rfl hweight
    _ = ∑ z ∈ s.image gridIndex, leafReciprocal (a, b) * gridWeight z := by
      rw [sum_image hj]
    _ ≤ leafReciprocal (a, b) * (4 / 3 * (25 / 24)) := by
      have h := hasSum_gridWeight.mul_left (leafReciprocal (a, b))
      rw [← h.tsum_eq]
      exact h.summable.sum_le_tsum _ fun z _ => by
        unfold leafReciprocal gridWeight
        positivity

/-- The exact \(7/72\) envelope bounds every finite family of eligible shapes. -/
theorem leaf_reciprocal_sum_le (s : Finset (ℕ × ℕ))
    (hs : ∀ z ∈ s, 1 ≤ z.1 ∧ 1 ≤ z.2 ∧ Odd (z.1 + z.2)) :
    ∑ z ∈ s, leafReciprocal z ≤ 7 / 72 := by
  classical
  let oddFirst := s.filter (fun z => z.1 % 2 = 1)
  let evenFirst := s.filter (fun z => z.1 % 2 ≠ 1)
  have hodd : ∀ z ∈ oddFirst,
      z.1 = 2 * (gridIndex z).1 + 1 ∧ z.2 = 2 * (gridIndex z).2 + 2 := by
    intro z hz
    have hmem := mem_filter.mp hz
    obtain ⟨h1, h2, k, hk⟩ := hs z hmem.1
    have hpar := hmem.2
    unfold gridIndex
    dsimp
    omega
  have heven : ∀ z ∈ evenFirst,
      z.1 = 2 * (gridIndex z).1 + 2 ∧ z.2 = 2 * (gridIndex z).2 + 1 := by
    intro z hz
    have hmem := mem_filter.mp hz
    obtain ⟨h1, h2, k, hk⟩ := hs z hmem.1
    have hpar := hmem.2
    unfold gridIndex
    dsimp
    omega
  have hA := reciprocal_sum_block oddFirst 1 2 hodd
  have hB := reciprocal_sum_block evenFirst 2 1 heven
  have hA_const : leafReciprocal (1, 2) * (4 / 3 * (25 / 24)) = 1 / 36 := by
    norm_num [leafReciprocal]
  have hB_const : leafReciprocal (2, 1) * (4 / 3 * (25 / 24)) = 5 / 72 := by
    norm_num [leafReciprocal]
  have hsplit : (∑ z ∈ oddFirst, leafReciprocal z) + (∑ z ∈ evenFirst, leafReciprocal z) =
      ∑ z ∈ s, leafReciprocal z := sum_filter_add_sum_filter_not s _ _
  rw [hA_const] at hA
  rw [hB_const] at hB
  rw [← hsplit]
  linarith

/-- Subtract a disjoint, exhaustively checked collection of small shapes from the envelope. -/
theorem leaf_reciprocal_tail_le (s checked : Finset (ℕ × ℕ))
    (hdis : Disjoint s checked)
    (hs : ∀ z ∈ s ∪ checked, 1 ≤ z.1 ∧ 1 ≤ z.2 ∧ Odd (z.1 + z.2)) :
    ∑ z ∈ s, leafReciprocal z ≤ 7 / 72 - ∑ z ∈ checked, leafReciprocal z := by
  have h := leaf_reciprocal_sum_le (s ∪ checked) hs
  rw [sum_union hdis] at h
  linarith

/-- The product bound after removing the enumerated non-Mersenne shapes. -/
theorem non_mersenne_tail_prod_le (s checked : Finset (ℕ × ℕ)) (X : ℝ)
    (hX : 0 < X) (hdis : Disjoint s checked)
    (hshape : ∀ z ∈ s ∪ checked, 1 ≤ z.1 ∧ 1 ≤ z.2 ∧ Odd (z.1 + z.2))
    (hlarge : ∀ z ∈ s, X + 2 ≤ (2 : ℝ) ^ z.1 * (5 : ℝ) ^ z.2)
    (hB : 2 * (X + 2) / X * (7 / 72 - ∑ z ∈ checked, leafReciprocal z) < 1) :
    (∏ z ∈ s, (1 + 2 / ((2 : ℝ) ^ z.1 * (5 : ℝ) ^ z.2 - 2))) ≤
      1 / (1 - 2 * (X + 2) / X * (7 / 72 - ∑ z ∈ checked, leafReciprocal z)) := by
  let C : ℝ := 2 * (X + 2) / X
  have hC : 0 ≤ C := by dsimp [C]; positivity
  have hle (z : ℕ × ℕ) (hz : z ∈ s) :
      2 / ((2 : ℝ) ^ z.1 * (5 : ℝ) ^ z.2 - 2) ≤ C * leafReciprocal z := by
    let w : ℝ := (2 : ℝ) ^ z.1 * (5 : ℝ) ^ z.2
    have hw := hlarge z hz
    change X + 2 ≤ w at hw
    have hden : 0 < w - 2 := by linarith
    have hpos : 0 < w := by linarith
    change 2 / (w - 2) ≤ (2 * (X + 2) / X) * w⁻¹
    calc
      _ ≤ 2 * (X + 2) / (X * w) :=
        (div_le_div_iff₀ hden (mul_pos hX hpos)).2 (by nlinarith)
      _ = _ := by
        simp only [div_eq_mul_inv, mul_inv_rev]
        ring
  refine path_correction_prod_le_of_sum_le s _ _ ?_ hB ?_
  · intro z hz
    apply div_nonneg (by norm_num)
    linarith [hlarge z hz]
  · calc
      _ ≤ ∑ z ∈ s, C * leafReciprocal z := sum_le_sum hle
      _ = C * ∑ z ∈ s, leafReciprocal z := (mul_sum ..).symm
      _ ≤ _ := mul_le_mul_of_nonneg_left
        (leaf_reciprocal_tail_le s checked hdis hshape) hC

/-- Product bound for any finite selection of the remaining odd Mersenne exponents. -/
theorem mersenne_tail_prod_le (s : Finset ℕ) (m₀ : ℕ) (hm₀ : 3 ≤ m₀) :
    (∏ j ∈ s, (1 + 2 / ((2 : ℝ) ^ (m₀ + 2 * j) - 2))) ≤
      1 / (1 - 8 / (3 * ((2 : ℝ) ^ m₀ - 2))) := by
  let A : ℝ := (2 : ℝ) ^ m₀
  have hA : 8 ≤ A := by
    have hp : (2 : ℝ) ^ 3 ≤ A := pow_le_pow_right₀ (by norm_num) hm₀
    norm_num at hp
    exact hp
  have hden : 0 < A - 2 := by linarith
  have hbase : 0 ≤ (2 : ℝ) / (A - 2) := by positivity
  have hle (j : ℕ) :
      2 / ((2 : ℝ) ^ (m₀ + 2 * j) - 2) ≤
        (2 / (A - 2)) * (1 / 4) ^ j := by
    have hj : 1 ≤ (4 : ℝ) ^ j := one_le_pow₀ (by norm_num)
    rw [pow_add, pow_mul, show (2 : ℝ) ^ 2 = 4 by norm_num]
    change 2 / (A * (4 : ℝ) ^ j - 2) ≤ (2 / (A - 2)) * (1 / 4) ^ j
    calc
      2 / (A * (4 : ℝ) ^ j - 2) ≤ 2 / ((A - 2) * (4 : ℝ) ^ j) :=
        div_le_div_of_nonneg_left (by norm_num) (by positivity) (by nlinarith)
      _ = (2 / (A - 2)) * (1 / 4) ^ j := by
        simp only [div_eq_mul_inv, mul_inv_rev, one_mul, inv_pow]
        ring
  have hs : ∑ j ∈ s, (2 : ℝ) / ((2 : ℝ) ^ (m₀ + 2 * j) - 2) ≤
      8 / (3 * (A - 2)) := by
    have hg := hasSum_quarter.mul_left ((2 : ℝ) / (A - 2))
    calc
      _ ≤ ∑ j ∈ s, (2 / (A - 2)) * (1 / 4) ^ j :=
        sum_le_sum fun j _ => hle j
      _ ≤ (2 / (A - 2)) * (4 / 3) := by
        rw [← hg.tsum_eq]
        exact hg.summable.sum_le_tsum _ fun _ _ => mul_nonneg hbase (by positivity)
      _ = _ := by
        field_simp
        ring
  have hB : (8 : ℝ) / (3 * (A - 2)) < 1 := by
    exact (div_lt_iff₀ (by positivity)).2 (by linarith)
  exact path_correction_prod_le_of_sum_le s
    (fun j => 2 / ((2 : ℝ) ^ (m₀ + 2 * j) - 2)) _ (fun j _ => by
      have hpow : (2 : ℝ) ^ 3 ≤ (2 : ℝ) ^ (m₀ + 2 * j) :=
        pow_le_pow_right₀ (by norm_num) (by omega)
      apply div_nonneg (by norm_num)
      norm_num at hpow
      linarith) hB hs

#print axioms path_correction_prod_le
#print axioms leaf_reciprocal_tail_le
#print axioms non_mersenne_tail_prod_le
#print axioms mersenne_tail_prod_le

end Erdos1052FixedCore

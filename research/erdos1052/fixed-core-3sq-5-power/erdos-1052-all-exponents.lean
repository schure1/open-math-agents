import «erdos-1052-forced-table-cases»
import «erdos-1052-ordinary-table-case»
import «erdos-1052-paired-table-case»
import «erdos-1052-small-binary-integration»
import Mathlib.Tactic.NormNum.Prime
import Mathlib.Tactic.Linarith

/-!
# Exhaustion of the fixed-core cases

The exponent split below reduces the exclusion to the numerical inequalities for the
finite tables.
-/

namespace Erdos1052FixedCore

open Finset Erdos1052ChildPaths Erdos1052ExceptionPaths
open scoped BigOperators

/-- Small labels that remain possible in a two-exception completion. -/
def smallExceptionalPrimes : Finset ℕ := {11, 23, 29, 41, 47}

/-- The exact numerical statements required by the exponent split. -/
structure FixedCoreCapBounds : Prop where
  ordinary_large : graphCap ordinaryResidualConfig * (8 / 7 : ℚ) * (108 / 105) < 17951 / 10000
  paired_small : ∀ p q, p ∈ smallExceptionalPrimes → q ∈ smallExceptionalPrimes → p < q →
    graphCap ⟨4096, 13, 2, none, [], some [p, q]⟩ < 891 / 500
  forced_core_two : graphCap forcedCoreTwoConfig < 171 / 100
  forced_binary_six : graphCap forcedBinarySixConfig < 177 / 100

private def exceptionalSet (S : Finset ℕ) : Finset ℕ :=
  S.filter fun p => p % 3 = 2

private def ordinaryCeiling : ℚ := 879599 / 576000

private theorem ordinary_graph_le_ceiling (caps : FixedCoreCapBounds) :
    graphCap ordinaryResidualConfig ≤ ordinaryCeiling := by
  have h := caps.ordinary_large
  unfold ordinaryCeiling
  linarith

private theorem simple_ge_seven {p : ℕ} (hp : SimplePrime p) : 7 ≤ p := by
  obtain ⟨hprime, hn2, hn3, hn5⟩ := hp
  have h2 := hprime.two_le
  have hn4 : p ≠ 4 := fun h => (by decide : ¬Nat.Prime 4) (h ▸ hprime)
  have hn6 : p ≠ 6 := fun h => (by decide : ¬Nat.Prime 6) (h ▸ hprime)
  omega

private theorem exceptional_ge_eleven {p : ℕ} (hp : SimplePrime p) (hmod : p % 3 = 2) :
    11 ≤ p := by
  have h7 := simple_ge_seven hp
  have hn8 : p ≠ 8 := fun h => (by decide : ¬Nat.Prime 8) (h ▸ hp.1)
  omega

private theorem exception_three_cost {p : ℕ} (hp : p % 3 = 2) :
    1 ≤ (p + 1).factorization 3 := by
  have hdvd : 3 ∣ p + 1 := Nat.dvd_iff_mod_eq_zero.mpr (by omega)
  exact ((by decide : Nat.Prime 3).dvd_iff_one_le_factorization
    (by omega : p + 1 ≠ 0)).mp hdvd

private theorem exceptional_cap_nonneg {p : ℕ} (hp : 2 ≤ p) : 0 ≤ (exceptionalCap p : ℚ) :=
  zero_le_one.trans ((one_le_simpleFactor p).trans (simpleFactor_le_exceptionalCap hp))

private theorem exceptional_product_nonneg {S : Finset ℕ} (hS : ∀ p ∈ S, SimplePrime p) :
    0 ≤ (∏ p ∈ exceptionalSet S, exceptionalCap p : ℚ) := by
  apply Finset.prod_nonneg
  intro p hp
  exact exceptional_cap_nonneg (hS p (mem_filter.mp hp).1).1.two_le

private theorem required_le_ceiling_of_exceptional_bound {a e : ℕ} {S : Finset ℕ} {c : ℚ}
    (caps : FixedCoreCapBounds) (ha : a ≠ 0) (he : e ≠ 0)
    (hS : ∀ p ∈ S, SimplePrime p)
    (hperfect : Erdos1052.IsUnitaryPerfect (completion a e S))
    (hc : (∏ p ∈ exceptionalSet S, exceptionalCap p : ℚ) ≤ c) :
    requiredAbundance a e ≤ c * ordinaryCeiling := by
  have h := completion_abundance_le_exceptional_ordinary_table ha he hS hperfect
  change requiredAbundance a e ≤
    (∏ p ∈ exceptionalSet S, exceptionalCap p : ℚ) * graphCap ordinaryResidualConfig at h
  exact h.trans ((mul_le_mul_of_nonneg_left (ordinary_graph_le_ceiling caps)
    (exceptional_product_nonneg hS)).trans
    (mul_le_mul_of_nonneg_right hc (by norm_num [ordinaryCeiling])))

private theorem small_exceptional_product {S E : Finset ℕ} (hS : ∀ p ∈ S, SimplePrime p)
    (hE : E ⊆ exceptionalSet S) (hcard : E.card ≤ 1) :
    (∏ p ∈ E, exceptionalCap p : ℚ) ≤ 8 / 7 := by
  calc
    _ ≤ ∏ _ ∈ E, (8 / 7 : ℚ) := by
      apply Finset.prod_le_prod
      · intro p hp
        exact exceptional_cap_nonneg (hS p (mem_filter.mp (hE hp)).1).1.two_le
      · intro p hp
        obtain ⟨hpS, hpmod⟩ := mem_filter.mp (hE hp)
        have hle := exceptionalCap_antitone (K := ℚ) (by decide : 2 ≤ 11)
          (exceptional_ge_eleven (hS p hpS) hpmod)
        simpa only [show (exceptionalCap 11 : ℚ) = 8 / 7 by norm_num [exceptionalCap]] using hle
    _ = (8 / 7 : ℚ) ^ E.card := Finset.prod_const _
    _ ≤ (8 / 7 : ℚ) ^ 1 := pow_le_pow_right₀ (by norm_num) hcard
    _ = _ := pow_one _

private theorem one_exception_ceiling_from_card {a e : ℕ} {S : Finset ℕ}
    (caps : FixedCoreCapBounds)
    (ha : a ≠ 0) (he : e ≠ 0) (hS : ∀ p ∈ S, SimplePrime p)
    (hperfect : Erdos1052.IsUnitaryPerfect (completion a e S))
    (hcard : (exceptionalSet S).card ≤ 1) :
    requiredAbundance a e ≤ 125657 / 72000 := by
  have h := required_le_ceiling_of_exceptional_bound caps ha he hS hperfect
    (small_exceptional_product hS Subset.rfl hcard)
  norm_num [ordinaryCeiling] at h ⊢
  exact h

private theorem one_exception_ceiling {a e : ℕ} {S : Finset ℕ} (caps : FixedCoreCapBounds)
    (ha : a ≠ 0) (he : e ≠ 0) (hS : ∀ p ∈ S, SimplePrime p)
    (hperfect : Erdos1052.IsUnitaryPerfect (completion a e S))
    (hcharge : 1 ≤ (1 + 2 ^ a).factorization 3 + (1 + 5 ^ e).factorization 3) :
    requiredAbundance a e ≤ 125657 / 72000 := by
  have hc := exceptional_count ha he hS hperfect
  change (1 + 2 ^ a).factorization 3 + (1 + 5 ^ e).factorization 3 +
    (exceptionalSet S).card ≤ 2 at hc
  exact one_exception_ceiling_from_card caps ha he hS hperfect (by omega)

private theorem seeded_prime_mem {a e p : ℕ} {S : Finset ℕ}
    (ha : a ≠ 0) (he : e ≠ 0) (hS : ∀ r ∈ S, SimplePrime r)
    (hperfect : Erdos1052.IsUnitaryPerfect (completion a e S))
    (hp : SimplePrime p)
    (hsource : 1 ≤ (1 + 2 ^ a).factorization p + (1 + 5 ^ e).factorization p) : p ∈ S := by
  by_contra hnot
  obtain ⟨_, hp2, hp3, hp5⟩ := hp
  have h := completion_valuation_balance ha he hS hperfect p
  simp only [hnot, hp2, hp3, hp5, if_false, zero_add] at h
  omega

private theorem successor_charge_le_two {a e : ℕ} {S : Finset ℕ}
    (ha : a ≠ 0) (he : e ≠ 0) (hS : ∀ r ∈ S, SimplePrime r)
    (hperfect : Erdos1052.IsUnitaryPerfect (completion a e S)) :
    successorCharge S 3 ≤ 2 := by
  have h := completion_residual_three_le ha he hS hperfect
    (empty_subset S) (Subset.rfl : S ⊆ S) (disjoint_empty_left S)
  omega

private theorem two_distinct_three_costs {p q : ℕ} {S : Finset ℕ}
    (hp : p ∈ S) (hq : q ∈ S) (hne : p ≠ q) :
    (p + 1).factorization 3 + (q + 1).factorization 3 ≤ successorCharge S 3 := by
  have hsub : ({p, q} : Finset ℕ) ⊆ S := insert_subset_iff.mpr ⟨hp, singleton_subset_iff.mpr hq⟩
  simpa [successorCharge, hne] using
    (Finset.sum_le_sum_of_subset (f := fun r => (r + 1).factorization 3) hsub)

private theorem contradict_required_lower {a e a₀ e₀ : ℕ} {c : ℚ}
    (ha : a₀ ≤ a) (he : e₀ ≤ e) (hc : c < requiredAbundance a₀ e₀)
    (hupper : requiredAbundance a e ≤ c) : False :=
  (not_le_of_gt hc) ((requiredAbundance_mono ha he).trans hupper)

private theorem no_binary_four (caps : FixedCoreCapBounds) {e : ℕ} {S : Finset ℕ}
    (he : 3 ≤ e) (hS : ∀ p ∈ S, SimplePrime p) :
    ¬ Erdos1052.IsUnitaryPerfect (completion 4 e S) := by
  intro hperfect
  have he0 : e ≠ 0 := by omega
  have hseed : 1 ≤ (1 + 2 ^ (4 : ℕ) : ℕ).factorization 17 :=
    ((by decide : Nat.Prime 17).dvd_iff_one_le_factorization (by decide)).mp (by decide)
  have h17 : 17 ∈ S := seeded_prime_mem (by decide) he0 hS hperfect
    (by norm_num [SimplePrime]) (by omega)
  have h17E : 17 ∈ exceptionalSet S := mem_filter.mpr ⟨h17, by decide⟩
  have hcharge : 2 ≤ (17 + 1 : ℕ).factorization 3 :=
    ((by decide : Nat.Prime 3).pow_dvd_iff_le_factorization (by decide)).mp (by decide)
  have hsum := successor_charge_le_two (by decide) he0 hS hperfect
  have hsingle : exceptionalSet S = {17} := by
    apply subset_antisymm _ (singleton_subset_iff.mpr h17E)
    intro q hq
    obtain ⟨hqS, hqmod⟩ := mem_filter.mp hq
    rw [mem_singleton]
    by_contra hnq
    have hval := exception_three_cost hqmod
    have hcosts := two_distinct_three_costs h17 hqS (Ne.symm hnq)
    omega
  have hc : (∏ p ∈ exceptionalSet S, exceptionalCap p : ℚ) ≤ 12 / 11 := by
    rw [hsingle, prod_singleton]
    norm_num [exceptionalCap]
  exact contradict_required_lower (le_refl 4) he (by norm_num [ordinaryCeiling, requiredAbundance])
    (required_le_ceiling_of_exceptional_bound caps (by decide) he0 hS hperfect hc)

private theorem no_binary_five_with_core_three {e : ℕ} {S : Finset ℕ}
    (he : e ≠ 0) (hthree : 3 ∣ 1 + 5 ^ e) (hS : ∀ p ∈ S, SimplePrime p) :
    ¬ Erdos1052.IsUnitaryPerfect (completion 5 e S) := by
  intro hperfect
  have hb : 1 ≤ (1 + 2 ^ (5 : ℕ) : ℕ).factorization 3 :=
    ((by decide : Nat.Prime 3).dvd_iff_one_le_factorization (by decide)).mp (by decide)
  have hn : 1 + (5 : ℕ)^e ≠ 0 := by rw [Nat.add_comm]; exact Nat.succ_ne_zero _
  have hc := ((by decide : Nat.Prime 3).dvd_iff_one_le_factorization hn).mp hthree
  have hseed : 1 ≤ (1 + 2 ^ (5 : ℕ) : ℕ).factorization 11 :=
    ((by decide : Nat.Prime 11).dvd_iff_one_le_factorization (by decide)).mp (by decide)
  have h11 : 11 ∈ S := seeded_prime_mem (by decide) he hS hperfect
    (by norm_num [SimplePrime]) (by omega)
  have h11E : 11 ∈ exceptionalSet S := mem_filter.mpr ⟨h11, by decide⟩
  have hcard : 0 < (exceptionalSet S).card := card_pos.mpr ⟨11, h11E⟩
  have h := exceptional_count (by decide : (5 : ℕ) ≠ 0) he hS hperfect
  change (1 + 2 ^ (5 : ℕ) : ℕ).factorization 3 + (1 + 5 ^ e).factorization 3 +
    (exceptionalSet S).card ≤ 2 at h
  omega

private theorem no_core_four_binary_le_six {a : ℕ} {S : Finset ℕ}
    (ha : a ≠ 0) (ha6 : a ≤ 6) (hS : ∀ p ∈ S, SimplePrime p) :
    ¬ Erdos1052.IsUnitaryPerfect (completion a 4 S) := by
  intro hperfect
  have hseed : 1 ≤ (1 + 5 ^ (4 : ℕ) : ℕ).factorization 313 :=
    ((by norm_num : Nat.Prime 313).dvd_iff_one_le_factorization (by decide)).mp (by decide)
  have h313 : 313 ∈ S := seeded_prime_mem ha (by decide) hS hperfect
    (by norm_num [SimplePrime]) (by omega)
  have h157 : 157 ∈ S := successor_forces_prime ha (by decide) hS hperfect
    (by norm_num [SimplePrime]) h313 (by decide)
  have h79 : 79 ∈ S := successor_forces_prime ha (by decide) hS hperfect
    (by norm_num [SimplePrime]) h157 (by decide)
  have h1 : 1 ≤ (313 + 1 : ℕ).factorization 2 :=
    (Nat.prime_two.dvd_iff_one_le_factorization (by decide)).mp (by decide)
  have h2 : 1 ≤ (157 + 1 : ℕ).factorization 2 :=
    (Nat.prime_two.dvd_iff_one_le_factorization (by decide)).mp (by decide)
  have h3 : 4 ≤ (79 + 1 : ℕ).factorization 2 :=
    (Nat.prime_two.pow_dvd_iff_le_factorization (by decide)).mp (by decide)
  have hs : ({313, 157, 79} : Finset ℕ) ⊆ S :=
    insert_subset_iff.mpr ⟨h313, insert_subset_iff.mpr ⟨h157, singleton_subset_iff.mpr h79⟩⟩
  have hsum : (313 + 1 : ℕ).factorization 2 + (157 + 1 : ℕ).factorization 2 +
      (79 + 1 : ℕ).factorization 2 ≤ successorCharge S 2 := by
    simpa [successorCharge, add_assoc] using
      (Finset.sum_le_sum_of_subset (f := fun p => (p + 1).factorization 2) hs)
  have h10 : 1 ≤ (10 : ℕ).factorization 2 :=
    (Nat.prime_two.dvd_iff_one_le_factorization (by decide)).mp (by decide)
  have h626 : 1 ≤ (1 + 5 ^ (4 : ℕ) : ℕ).factorization 2 :=
    (Nat.prime_two.dvd_iff_one_le_factorization (by decide)).mp (by decide)
  have hnot : 2 ∉ S := fun hp => (hS 2 hp).2.1 rfl
  have hb : (1 + 2 ^ a).factorization 2 + (10 : ℕ).factorization 2 +
      (1 + 5 ^ (4 : ℕ) : ℕ).factorization 2 + successorCharge S 2 = 1 + a := by
    simpa [successorCharge, Nat.add_comm 1, hnot] using
      completion_valuation_balance ha (by decide) hS hperfect 2
  omega

private theorem large_exceptional_product {S : Finset ℕ} {p : ℕ}
    (hS : ∀ q ∈ S, SimplePrime q) (hcard : (exceptionalSet S).card ≤ 2)
    (hp : p ∈ exceptionalSet S) (hlarge : 59 ≤ p) :
    (∏ q ∈ exceptionalSet S, exceptionalCap q : ℚ) ≤ (120 / 117) * (8 / 7) := by
  have hcard' : ((exceptionalSet S).erase p).card ≤ 1 := by
    rw [card_erase_of_mem hp]
    omega
  have hrest := small_exceptional_product hS (erase_subset p (exceptionalSet S)) hcard'
  have hcap := exceptionalCap_antitone (K := ℚ) (by decide : 2 ≤ 59) hlarge
  rw [← mul_prod_erase _ _ hp]
  have hnonneg : 0 ≤ (∏ q ∈ (exceptionalSet S).erase p, exceptionalCap q : ℚ) := by
    apply Finset.prod_nonneg
    intro q hq
    exact exceptional_cap_nonneg (hS q (mem_filter.mp (mem_of_mem_erase hq)).1).1.two_le
  have h := mul_le_mul hcap hrest hnonneg (exceptional_cap_nonneg (by decide : 2 ≤ 59))
  simpa only [show (exceptionalCap 59 : ℚ) = 120 / 117 by norm_num [exceptionalCap]] using h

private theorem small_exception_label {p : ℕ} (hp : SimplePrime p) (hmod : p % 3 = 2)
    (hbound : p < 59) (hcost : (p + 1).factorization 3 ≤ 1) : p ∈ smallExceptionalPrimes := by
  have hmin := exceptional_ge_eleven hp hmod
  have hodd : p % 2 = 1 := by
    by_contra h
    have hd : 2 ∣ p := Nat.dvd_iff_mod_eq_zero.mpr (by omega)
    exact hp.2.1 ((Nat.prime_dvd_prime_iff_eq Nat.prime_two hp.1).mp hd).symm
  have hvals : p = 11 ∨ p = 17 ∨ p = 23 ∨ p = 29 ∨ p = 35 ∨ p = 41 ∨ p = 47 ∨ p = 53 := by
    omega
  rcases hvals with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · decide
  · have hval : 2 ≤ (17 + 1 : ℕ).factorization 3 :=
      ((by decide : Nat.Prime 3).pow_dvd_iff_le_factorization (by decide)).mp (by decide)
    omega
  · decide
  · decide
  · exact ((by decide : ¬Nat.Prime 35) hp.1).elim
  · decide
  · decide
  · have hval : 3 ≤ (53 + 1 : ℕ).factorization 3 :=
      ((by decide : Nat.Prime 3).pow_dvd_iff_le_factorization (by decide)).mp (by decide)
    omega

private theorem no_large_parameters (caps : FixedCoreCapBounds) {a e : ℕ} {S : Finset ℕ}
    (ha : 8 ≤ a) (he : 4 ≤ e) (hS : ∀ p ∈ S, SimplePrime p) :
    ¬ Erdos1052.IsUnitaryPerfect (completion a e S) := by
  intro hperfect
  have ha0 : a ≠ 0 := by omega
  have he0 : e ≠ 0 := by omega
  have hC := exceptional_count ha0 he0 hS hperfect
  change _ + _ + (exceptionalSet S).card ≤ 2 at hC
  have hcard : (exceptionalSet S).card ≤ 2 := by omega
  by_cases hsingle : (exceptionalSet S).card ≤ 1
  · exact contradict_required_lower ha he (by norm_num [requiredAbundance])
      (one_exception_ceiling_from_card caps ha0 he0 hS hperfect hsingle)
  by_cases hlarge : ∃ p ∈ exceptionalSet S, 59 ≤ p
  · obtain ⟨p, hp, h59⟩ := hlarge
    have hup := required_le_ceiling_of_exceptional_bound caps ha0 he0 hS hperfect
      (large_exceptional_product hS hcard hp h59)
    exact contradict_required_lower ha he (by norm_num [ordinaryCeiling, requiredAbundance]) hup
  have htwo : (exceptionalSet S).card = 2 := by omega
  obtain ⟨p, q, hpq, hpqE⟩ := Finset.card_eq_two.mp htwo
  have hpE : p ∈ exceptionalSet S := by simp [hpqE]
  have hqE : q ∈ exceptionalSet S := by simp [hpqE]
  obtain ⟨hpS, hpmod⟩ := mem_filter.mp hpE
  obtain ⟨hqS, hqmod⟩ := mem_filter.mp hqE
  have hp59 : p < 59 := lt_of_not_ge fun h => hlarge ⟨p, hpE, h⟩
  have hq59 : q < 59 := lt_of_not_ge fun h => hlarge ⟨q, hqE, h⟩
  have hcharge := two_distinct_three_costs hpS hqS hpq
  have hBudget := successor_charge_le_two ha0 he0 hS hperfect
  have hp1 := exception_three_cost hpmod
  have hq1 := exception_three_cost hqmod
  have hpSmall := small_exception_label (hS p hpS) hpmod hp59 (by omega)
  have hqSmall := small_exception_label (hS q hqS) hqmod hq59 (by omega)
  have hpair : ∀ r ∈ S, r % 3 = 2 → r = p ∨ r = q := by
    intro r hr hm
    have hrE : r ∈ exceptionalSet S := mem_filter.mpr ⟨hr, hm⟩
    simpa only [hpqE, mem_insert, mem_singleton] using hrE
  have hupper : requiredAbundance a e ≤ 891 / 500 := by
    rcases lt_or_gt_of_ne hpq with hlt | hgt
    · have h := completion_abundance_le_paired_table ha0 he0 hS (by omega : p ≤ 4096)
        (by omega : q ≤ 4096) hpair hperfect
      exact h.trans (caps.paired_small p q hpSmall hqSmall hlt).le
    · have h := completion_abundance_le_paired_table ha0 he0 hS (by omega : q ≤ 4096)
        (by omega : p ≤ 4096) (fun r hr hm => (hpair r hr hm).symm) hperfect
      exact h.trans (caps.paired_small q p hqSmall hpSmall hgt).le
  exact contradict_required_lower ha he (by norm_num [requiredAbundance]) hupper

/-- Given the exact finite cap comparisons, every completion of this odd core is excluded. -/
theorem no_perfect_completion_of_cap_bounds (caps : FixedCoreCapBounds) {a e : ℕ} {S : Finset ℕ}
    (he : 2 ≤ e) (hS : ∀ p ∈ S, SimplePrime p) :
    ¬ Erdos1052.IsUnitaryPerfect (completion a e S) := by
  intro hperfect
  by_cases ha3 : a ≤ 3
  · exact no_perfect_completion_binary_le_three ha3 he hS hperfect
  have ha0 : a ≠ 0 := by omega
  have he0 : e ≠ 0 := by omega
  by_cases he2 : e = 2
  · subst e
    by_cases ha6 : a ≤ 6
    · exact no_perfect_completion_two_binary_le_six ha6 hS hperfect
    · exact contradict_required_lower (by omega : 7 ≤ a) (le_refl 2)
        (by norm_num [requiredAbundance])
        ((core_two_abundance_le_forced_table ha0 hS hperfect).trans caps.forced_core_two.le)
  have he3 : 3 ≤ e := by omega
  by_cases ha4 : a = 4
  · subst a
    exact no_binary_four caps he3 hS hperfect
  by_cases ha5 : a = 5
  · subst a
    by_cases he6 : 6 ≤ e
    · have hb : 1 ≤ (1 + 2 ^ (5 : ℕ) : ℕ).factorization 3 :=
        ((by decide : Nat.Prime 3).dvd_iff_one_le_factorization (by decide)).mp (by decide)
      have hh := one_exception_ceiling caps ha0 he0 hS hperfect (by omega)
      exact contradict_required_lower (le_refl 5) he6 (by norm_num [requiredAbundance]) hh
    · have hvals : e = 3 ∨ e = 4 ∨ e = 5 := by omega
      rcases hvals with rfl | rfl | rfl
      · exact no_binary_five_with_core_three he0 (by decide) hS hperfect
      · exact no_core_four_binary_le_six ha0 (by decide) hS hperfect
      · exact no_binary_five_with_core_three he0 (by decide) hS hperfect
  have ha6 : 6 ≤ a := by omega
  by_cases heEq3 : e = 3
  · subst e
    have hb : 1 ≤ (1 + 5 ^ (3 : ℕ) : ℕ).factorization 3 :=
      ((by decide : Nat.Prime 3).dvd_iff_one_le_factorization (by decide)).mp (by decide)
    have hh := one_exception_ceiling caps ha0 he0 hS hperfect (by omega)
    exact contradict_required_lower ha6 (le_refl 3) (by norm_num [requiredAbundance]) hh
  have he4 : 4 ≤ e := by omega
  by_cases haEq6 : a = 6
  · subst a
    by_cases he6 : 6 ≤ e
    · exact contradict_required_lower (le_refl 6) he6 (by norm_num [requiredAbundance])
        ((binary_six_abundance_le_forced_table he6 hS hperfect).trans caps.forced_binary_six.le)
    · have hvals : e = 4 ∨ e = 5 := by omega
      rcases hvals with rfl | rfl
      · exact no_core_four_binary_le_six ha0 (le_refl 6) hS hperfect
      · have hb : 1 ≤ (1 + 5 ^ (5 : ℕ) : ℕ).factorization 3 :=
          ((by decide : Nat.Prime 3).dvd_iff_one_le_factorization (by decide)).mp (by decide)
        have hh := one_exception_ceiling caps ha0 he0 hS hperfect (by omega)
        exact contradict_required_lower (le_refl 6) (le_refl 5) (by norm_num [requiredAbundance]) hh
  by_cases ha7 : a = 7
  · subst a
    have hb : 1 ≤ (1 + 2 ^ (7 : ℕ) : ℕ).factorization 3 :=
      ((by decide : Nat.Prime 3).dvd_iff_one_le_factorization (by decide)).mp (by decide)
    have hh := one_exception_ceiling caps ha0 he0 hS hperfect (by omega)
    exact contradict_required_lower (le_refl 7) he4 (by norm_num [requiredAbundance]) hh
  exact no_large_parameters caps (by omega) he4 hS hperfect

/-- The same exclusion stated directly in terms of a number's prime exponents. -/
theorem no_unitary_perfect_of_exact_core (caps : FixedCoreCapBounds) {n e : ℕ}
    (he : 2 ≤ e) (hn3 : n.factorization 3 = 2) (hn5 : n.factorization 5 = e)
    (hother : ∀ p : ℕ, SimplePrime p → n.factorization p ≤ 1) :
    ¬ Erdos1052.IsUnitaryPerfect n := by
  intro hperfect
  let S := n.primeFactors.filter fun p => p ≠ 2 ∧ p ≠ 3 ∧ p ≠ 5
  have hS : ∀ p ∈ S, SimplePrime p := by
    intro p hp
    obtain ⟨hprime, hne⟩ := mem_filter.mp hp
    exact ⟨Nat.prime_of_mem_primeFactors hprime, hne⟩
  have hprod : (∏ p ∈ S, p) ≠ 0 :=
    prod_ne_zero_iff.mpr fun p hp => (hS p hp).1.ne_zero
  have hcompletion0 : completion (n.factorization 2) e S ≠ 0 := by
    unfold completion
    exact mul_ne_zero (by positivity) hprod
  have hrepr : n = completion (n.factorization 2) e S := by
    apply Nat.eq_of_factorization_eq hperfect.2.ne' hcompletion0
    intro p
    rw [factorization_completion hS]
    by_cases h2 : p = 2
    · subst p
      simp [S]
    by_cases h3 : p = 3
    · subst p
      simp [S, hn3]
    by_cases h5 : p = 5
    · subst p
      simp [S, hn5]
    have hpEq : (p ∈ n.factorization.support) ↔ p ∈ n.primeFactors := by
      rw [Nat.support_factorization]
    by_cases hp : p ∈ n.primeFactors
    · have hnonzero := Finsupp.mem_support_iff.mp (hpEq.mpr hp)
      have hle := hother p ⟨Nat.prime_of_mem_primeFactors hp, h2, h3, h5⟩
      have hone : n.factorization p = 1 := by omega
      simp [S, hp, h2, h3, h5, hone]
    · have hzero : n.factorization p = 0 :=
        Finsupp.notMem_support_iff.mp (fun h => hp (hpEq.mp h))
      simp [S, hp, h2, h3, h5, hzero]
  rw [hrepr] at hperfect
  exact no_perfect_completion_of_cap_bounds caps he hS hperfect

#print axioms no_perfect_completion_of_cap_bounds
#print axioms no_unitary_perfect_of_exact_core

end Erdos1052FixedCore

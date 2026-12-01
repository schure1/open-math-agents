import «erdos-1052-completion-table-integration»
import «erdos-1052-exception-path-removal»

/-!
# The ordinary table for the residual of an actual fixed-core completion
-/

namespace Erdos1052FixedCore

open Finset Erdos1052ChildPaths Erdos1052ExceptionPaths
open scoped BigOperators

/-- The table with no exceptional vertices and no restriction on the five-budget. -/
def ordinaryResidualConfig : CapConfig := ⟨1024, 11, 0, none, [], some []⟩

private theorem ordinary_mod_three {p : ℕ} (hp : SimplePrime p) (hn : p % 3 ≠ 2) :
    p % 3 = 1 := by
  have hp0 : p % 3 ≠ 0 := by
    intro hzero
    have hdiv : 3 ∣ p := Nat.dvd_iff_mod_eq_zero.mpr hzero
    exact hp.2.2.1 ((Nat.prime_dvd_prime_iff_eq (by decide : (3 : ℕ).Prime) hp.1).mp hdiv).symm
  omega

/-- The exceptional paths contribute their own caps. The remaining simple primes
fit the ordinary graph table because their residual graph keeps all simple children. -/
theorem completion_abundance_le_exceptional_ordinary_table {a e : ℕ} {S : Finset ℕ}
    (ha : a ≠ 0) (he : e ≠ 0) (hS : ∀ p ∈ S, SimplePrime p)
    (hperfect : Erdos1052.IsUnitaryPerfect (completion a e S)) :
    requiredAbundance a e ≤
      (∏ p ∈ S.filter (fun p => p % 3 = 2), exceptionalCap p) *
        graphCap ordinaryResidualConfig := by
  let E := S.filter (fun p => p % 3 = 2)
  let parent := parentFromSuccessor S
  have hg : OrderedParent S parent :=
    completion_subgraph_ordered_parent ha he hS hperfect Subset.rfl
  let U := residual hg E
  have hE : E ⊆ S := filter_subset _ _
  have hU : U ⊆ S := sdiff_subset
  have hunique : ∀ p ∈ S, ∀ q ∈ S, ∀ r ∈ S, p ∣ q + 1 → p ∣ r + 1 → q = r := by
    intro p hp q hq r hr hpq hpr
    exact unique_parent ha he hS hperfect hp hq hr
      (by simpa only [Nat.add_comm] using hpq) (by simpa only [Nat.add_comm] using hpr)
  have hparent {p r : ℕ} (hp : p ∈ S) :
      parent p = some r ↔ r ∈ S ∧ p ∣ r + 1 :=
    parentFromSuccessor_eq_some_iff (hunique p hp)
  have hord {p : ℕ} (hp : p ∈ S) (hnotE : p ∉ E) : p % 3 = 1 :=
    ordinary_mod_three (hS p hp) (fun hmod => hnotE (mem_filter.mpr ⟨hp, hmod⟩))
  have hclosed : ∀ p ∈ U, ∀ q ∈ simpleChildren p, q ∈ U := by
    intro p hp q hq
    have hpS := hU hp
    have hqS := completion_simpleChildren_mem ha he hS hperfect hpS hq
    have hdiv := (mem_simpleChildren_iff.mp hq).2.2
    exact residual_keeps_children hg hE hqS ((hparent hqS).mpr ⟨hpS, hdiv⟩) hp
  have hgrowth : ∀ p ∈ E, ∀ r ∉ E, parent p = some r → 4 * p - 1 ≤ r := by
    intro p hp r hr heq
    have hpS := hE hp
    obtain ⟨hrS, hdiv⟩ := (hparent hpS).mp heq
    have hfour := ordinary_parent_growth (hS p hpS) (hS r hrS) (mem_filter.mp hp).2
      (hord hrS hr) (by simpa only [Nat.add_comm] using hdiv)
    omega
  have hthree : successorCharge U 3 ≤ ordinaryResidualConfig.remainingThree := by
    have hzero : successorCharge U 3 = 0 := by
      unfold successorCharge
      exact Finset.sum_eq_zero fun p hp => (successor_three_charge_zero_iff (hS p (hU hp))).mpr
        (hord (hU hp) (residual_avoids_exceptions hg hE hp))
    exact hzero.le.trans (Nat.zero_le _)
  have hfive : ∀ b, ordinaryResidualConfig.remainingFive = some b → successorCharge U 5 ≤ b := by
    intro b hb
    simp [ordinaryResidualConfig] at hb
  have hallowed : ∀ xs, ordinaryResidualConfig.exceptions = some xs →
      ∀ p ∈ U, p % 3 = 2 → p ∈ xs := by
    intro xs _hx p hp hmod
    exact ((residual_avoids_exceptions hg hE hp) (mem_filter.mpr ⟨hU hp, hmod⟩)).elim
  have hwithin : ∀ xs, ordinaryResidualConfig.exceptions = some xs →
      ∀ p ∈ xs, p ≤ ordinaryResidualConfig.cutoff := by
    intro xs hx p hp
    have hx' : [] = xs := Option.some.inj hx
    simp [← hx'] at hp
  have hforbid : ∀ p ∈ U, p ∉ ordinaryResidualConfig.forced := by
    simp [ordinaryResidualConfig]
  have htable := completion_residual_le_graph_tables ha he hS hperfect hU
    (cfg := ordinaryResidualConfig) (tailCutoffCorrect_1024 rfl rfl)
    hthree hfive hallowed hwithin hforbid hclosed
  have hUcap : (∏ p ∈ U, abundance p) ≤ graphCap ordinaryResidualConfig := by
    have hforced : ordinaryResidualConfig.forced = [] := rfl
    unfold graphCap
    rw [hforced, List.map_nil, List.prod_nil, one_mul]
    simpa only [mul_assoc] using htable
  have hsplit := prod_le_exceptionalCaps_mul_residual (K := ℚ) hg hE hgrowth
  change (∏ p ∈ S, abundance p) ≤ (∏ p ∈ E, exceptionalCap p) * (∏ p ∈ U, abundance p) at hsplit
  have hcap0 : 0 ≤ (∏ p ∈ E, exceptionalCap p : ℚ) := Finset.prod_nonneg fun p hp =>
    zero_le_one.trans ((one_le_simpleFactor p).trans
      (simpleFactor_le_exceptionalCap (hS p (hE hp)).1.two_le))
  rw [← completion_required_abundance ha he hS hperfect]
  exact hsplit.trans (mul_le_mul_of_nonneg_left hUcap hcap0)

#print axioms completion_abundance_le_exceptional_ordinary_table

end Erdos1052FixedCore

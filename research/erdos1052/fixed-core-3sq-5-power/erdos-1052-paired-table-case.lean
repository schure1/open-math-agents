import «erdos-1052-completion-table-integration»

/-! The table for a completion whose exceptional primes lie in a specified pair. -/

namespace Erdos1052FixedCore

open Finset
open scoped BigOperators

/-- Any two permitted exceptional labels within the cutoff give a direct table bound
for an actual completion. -/
theorem completion_abundance_le_paired_table {a e p q : ℕ} {S : Finset ℕ}
    (ha : a ≠ 0) (he : e ≠ 0) (hS : ∀ r ∈ S, SimplePrime r)
    (hp : p ≤ 4096) (hq : q ≤ 4096) (hpair : ∀ r ∈ S, r % 3 = 2 → r = p ∨ r = q)
    (hperfect : Erdos1052.IsUnitaryPerfect (completion a e S)) :
    requiredAbundance a e ≤ graphCap ⟨4096, 13, 2, none, [], some [p, q]⟩ := by
  let cfg : CapConfig := ⟨4096, 13, 2, none, [], some [p, q]⟩
  have hcfg : TailCutoffCorrect cfg := tailCutoffCorrect_4096 rfl rfl
  apply completion_abundance_le_graphCap ha he hS hperfect hcfg
  · simp [cfg]
  · simp [cfg]
  · simp [cfg]
  · change 2 ≤ committedCharge a e ∅ 3 + 2
    omega
  · simp [cfg]
  · intro xs hx r hr hmod
    change some [p, q] = some xs at hx
    have hs : xs = [p, q] := (Option.some.inj hx).symm
    subst xs
    have h := hpair r (mem_sdiff.mp hr).1 hmod
    simpa using h
  · intro xs hx r hr
    change some [p, q] = some xs at hx
    have hs : xs = [p, q] := (Option.some.inj hx).symm
    subst xs
    have h : r = p ∨ r = q := by simpa using hr
    rcases h with rfl | rfl
    · exact hp
    · exact hq

/-- The exact numerical threshold suffices to eliminate the pair at all larger exponents. -/
theorem no_completion_of_paired_table_bound {a e p q : ℕ} {S : Finset ℕ}
    (ha : 10 ≤ a) (he : 4 ≤ e) (hS : ∀ r ∈ S, SimplePrime r)
    (hp : p ≤ 4096) (hq : q ≤ 4096) (hpair : ∀ r ∈ S, r % 3 = 2 → r = p ∨ r = q)
    (hupper : graphCap ⟨4096, 13, 2, none, [], some [p, q]⟩ < 23040 / 12833) :
    ¬ Erdos1052.IsUnitaryPerfect (completion a e S) := by
  intro hperfect
  have hf : requiredAbundance 10 4 = 23040 / 12833 := by norm_num [requiredAbundance]
  have hlower := requiredAbundance_mono ha he
  rw [hf] at hlower
  have hbound := completion_abundance_le_paired_table
    (by omega : a ≠ 0) (by omega : e ≠ 0) hS hp hq hpair hperfect
  exact (not_le_of_gt hupper) (hlower.trans hbound)

#print axioms no_completion_of_paired_table_bound

end Erdos1052FixedCore

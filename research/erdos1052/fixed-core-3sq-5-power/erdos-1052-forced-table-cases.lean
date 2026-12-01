import «erdos-1052-completion-table-integration»

/-!
# The two tables with forced primes 7 and 13

The two cases specialize the completion bound to the rational expressions of the forced tables.
-/

namespace Erdos1052FixedCore

open Finset

/-- The finite-budget table for exponent two at five. -/
def forcedCoreTwoConfig : CapConfig := ⟨1024, 11, 2, some 1, [7, 13], none⟩

/-- The table with unrestricted residual five-budget after the binary seed at exponent six. -/
def forcedBinarySixConfig : CapConfig := ⟨4096, 13, 2, none, [7, 13], none⟩

private theorem forced_table_bound {a e : ℕ} {S : Finset ℕ} {cfg : CapConfig}
    (ha : a ≠ 0) (he : e ≠ 0) (hS : ∀ p ∈ S, SimplePrime p)
    (hperfect : Erdos1052.IsUnitaryPerfect (completion a e S))
    (hcfg : TailCutoffCorrect cfg) (hforced : cfg.forced = [7, 13])
    (hthree : cfg.remainingThree = 2) (hexceptions : cfg.exceptions = none)
    (hfive : ∀ b, cfg.remainingFive = some b → e ≤ committedCharge a e {7, 13} 5 + b)
    (hsource : 13 ∣ 1 + 2 ^ a ∨ 13 ∣ 1 + 5 ^ e) :
    requiredAbundance a e ≤ graphCap cfg := by
  obtain ⟨hT, hspent⟩ := forced_seven_thirteen_saturated ha he hS hperfect hsource
  have hset : cfg.forced.toFinset = ({7, 13} : Finset ℕ) := by simp [hforced]
  apply completion_abundance_le_graphCap ha he hS hperfect hcfg
  · simp [hforced]
  · simpa only [hset] using hT
  · simpa only [hset] using hspent
  · rw [hthree]
    omega
  · intro b hb
    simpa only [hset] using hfive b hb
  · intro xs hx
    simp [hexceptions] at hx
  · intro xs hx
    simp [hexceptions] at hx

/-- When the core exponent at five is two, the core forces 13 and then 7. -/
theorem core_two_abundance_le_forced_table {a : ℕ} {S : Finset ℕ}
    (ha : a ≠ 0) (hS : ∀ p ∈ S, SimplePrime p)
    (hperfect : Erdos1052.IsUnitaryPerfect (completion a 2 S)) :
    requiredAbundance a 2 ≤ graphCap forcedCoreTwoConfig := by
  apply forced_table_bound (cfg := forcedCoreTwoConfig) ha (by decide) hS hperfect
    (tailCutoffCorrect_1024 rfl rfl) rfl rfl rfl _ (Or.inr (by decide))
  intro b hb
  have hb' : b = 1 := by simpa [forcedCoreTwoConfig] using hb.symm
  have hcharge : 1 ≤ (10 : ℕ).factorization 5 :=
    ((by decide : Nat.Prime 5).dvd_iff_one_le_factorization (by decide)).mp (by decide)
  unfold committedCharge
  omega

/-- At binary exponent six, the seed 65 forces 13 and then 7. -/
theorem binary_six_abundance_le_forced_table {e : ℕ} {S : Finset ℕ}
    (he : 6 ≤ e) (hS : ∀ p ∈ S, SimplePrime p)
    (hperfect : Erdos1052.IsUnitaryPerfect (completion 6 e S)) :
    requiredAbundance 6 e ≤ graphCap forcedBinarySixConfig := by
  apply forced_table_bound (cfg := forcedBinarySixConfig) (by decide) (by omega) hS hperfect
    (tailCutoffCorrect_4096 rfl rfl) rfl rfl rfl _ (Or.inl (by decide))
  intro b hb
  simp [forcedBinarySixConfig] at hb

#print axioms core_two_abundance_le_forced_table
#print axioms binary_six_abundance_le_forced_table

end Erdos1052FixedCore

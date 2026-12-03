import «erdos-1052-nine-prefix»
import Mathlib.NumberTheory.LegendreSymbol.QuadraticReciprocity

/-! # Binary valuation of every prime-power donor from a Fermat-type seed -/

namespace Erdos1052Ten

theorem seed_prime_cap {a p : ℕ} (hp : p.Prime) (h2 : p≠2) (hd : p ∣ 2^a+1) :
    (p+1).factorization 2 ≤ if a%2=0 then 1 else 2 := by
  letI : Fact p.Prime := ⟨hp⟩
  have hz : (2:ZMod p)^a + 1 = 0 := by
    exact_mod_cast (ZMod.natCast_eq_zero_iff (2^a+1) p).mpr hd
  have hz' : (2:ZMod p)^a = -1 := eq_neg_of_add_eq_zero_left hz
  split
  · rename_i he
    have hhalf : a=2*(a/2) := by omega
    have hs : IsSquare (-1 : ZMod p) := by
      refine ⟨(2:ZMod p)^(a/2), ?_⟩
      have h := hz'.symm
      conv_rhs at h => rw [hhalf, Nat.mul_comm 2 _, pow_mul, pow_two]
      exact h
    have h4 := ZMod.exists_sq_eq_neg_one_iff.mp hs
    by_contra! h
    have hd4 := (Nat.prime_two.pow_dvd_iff_le_factorization (Nat.succ_ne_zero p)).mpr
      (show 2 ≤ (p+1).factorization 2 by omega)
    omega
  · rename_i ho
    have hhalf : a+1=2*((a+1)/2) := by omega
    have hs : IsSquare (-2 : ZMod p) := by
      refine ⟨(2:ZMod p)^((a+1)/2), ?_⟩
      have h : (2:ZMod p)^(a+1) = -2 := by rw [pow_succ, hz']; ring
      conv_lhs at h => rw [hhalf, Nat.mul_comm 2 _, pow_mul, pow_two]
      exact h.symm
    have h8 := (ZMod.exists_sq_eq_neg_two_iff h2).mp hs
    by_contra! h
    have hd8 := (Nat.prime_two.pow_dvd_iff_le_factorization (Nat.succ_ne_zero p)).mpr
      (show 3 ≤ (p+1).factorization 2 by omega)
    omega

theorem residual_prime_power_cap {a p e : ℕ} (hp : p.Prime) (h2 : p≠2) (hd : p ∣ 2^a+1) :
    (p^e+1).factorization 2 ≤ if a%2=0 then 1 else 2 :=
  (Erdos1052Nine.power_binary_cap (hp.odd_of_ne_two h2) e).trans (seed_prime_cap hp h2 hd)

#print axioms residual_prime_power_cap

end Erdos1052Ten


import «erdos-1052-fixed-core»
import «erdos-1052-small-binary»

/-! The small-exponent arithmetic exclusions for the upstream unitary-perfect predicate. -/

namespace Erdos1052FixedCore

/-- A unitary perfect completion of the specified core must have binary exponent at least four. -/
theorem no_perfect_completion_binary_le_three {a e : ℕ} {S : Finset ℕ}
    (ha : a ≤ 3) (he : 2 ≤ e) (hS : ∀ p ∈ S, SimplePrime p) :
    ¬ Erdos1052.IsUnitaryPerfect (completion a e S) := by
  have he0 : e ≠ 0 := by omega
  by_cases ha0 : a = 0
  · subst a
    exact no_perfect_completion_zero he0 hS
  intro hperfect
  exact Erdos1052SmallBinary.noSmallBinaryBalance (Nat.pos_of_ne_zero ha0) ha he hS
    (completion_balance ha0 he0 hS hperfect)

/-- For core $9\cdot5^2$, direct seed tests exclude binary exponents through six. -/
theorem no_perfect_completion_two_binary_le_six {a : ℕ} {S : Finset ℕ}
    (ha : a ≤ 6) (hS : ∀ p ∈ S, SimplePrime p) :
    ¬ Erdos1052.IsUnitaryPerfect (completion a 2 S) := by
  by_cases ha0 : a = 0
  · subst a
    exact no_perfect_completion_zero (by decide) hS
  intro hperfect
  exact Erdos1052SmallBinary.noTwoExponentThroughSix ha hS
    (completion_balance ha0 (by decide) hS hperfect)

#print axioms no_perfect_completion_binary_le_three
#print axioms no_perfect_completion_two_binary_le_six

end Erdos1052FixedCore
